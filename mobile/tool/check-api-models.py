#!/usr/bin/env python3
"""Fail when an OpenAPI response property is not represented by a mobile DTO."""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CONTRACT = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else ROOT / "contract/openapi-v1.json"
MODEL_FILE = ROOT / "lib/core/network/data/api_contract_models.dart"

SCHEMA_TO_DTO = {
    "HomeResponse": "ApiHomeResponse",
    "StokvelHomeItem": "ApiStokvelHomeItem",
    "StokvelResponse": "ApiStokvelResponse",
    "ContributionCycleResponse": "ApiCycleResponse",
    "ContributionResponse": "ApiContributionResponse",
    "ActivityFeedItemResponse": "ApiActivityFeedItemResponse",
    "ActivityFeedPageResponse": "ApiActivityFeedPageResponse",
    "ContributionCyclePageResponse": "ApiCyclePageResponse",
    "ContributionPageResponse": "ApiContributionPageResponse",
    "PayoutOrderResponse": "ApiPayoutOrderResponse",
    "PayoutOrderEntryResponse": "ApiPayoutOrderEntryResponse",
}

contract = json.loads(CONTRACT.read_text(encoding="utf-8"))
source = MODEL_FILE.read_text(encoding="utf-8")
schemas = contract.get("components", {}).get("schemas", {})
failures: list[str] = []

for schema_name, dto_name in SCHEMA_TO_DTO.items():
    schema = schemas.get(schema_name)
    if not schema:
        failures.append(f"OpenAPI schema missing: {schema_name}")
        continue
    marker = re.compile(r"abstract\s+class\s+" + re.escape(dto_name) + r"\b")
    match = marker.search(source)
    if match is None:
        failures.append(f"DTO missing: {dto_name} (for {schema_name})")
        continue
    start = match.start()
    end_candidates = [p for p in (source.find("@freezed", match.end()), source.find("/// API pages", start)) if p >= 0]
    end = min(end_candidates) if end_candidates else len(source)
    block = source[start:end]
    for prop in (schema.get("properties") or {}).keys():
        # Freezed named constructor arguments are the source of truth for DTO fields.
        if not re.search(r"\b" + re.escape(prop) + r"\s*,", block):
            failures.append(f"{schema_name}.{prop} is not mapped in {dto_name}")

if failures:
    print("OpenAPI-to-mobile-DTO drift detected:", file=sys.stderr)
    for failure in failures:
        print(f" - {failure}", file=sys.stderr)
    raise SystemExit(1)

print(f"Checked {len(SCHEMA_TO_DTO)} response schemas against {CONTRACT}.")
