## 10.0.0

- Update swagger specs for RW v2026.1.012
- **Breaking:** `fwutilityServerutcdatetimeGet()` now exists only on `Utilities`.
  It was removed from every other service.
- **Breaking:** Remove `Home.transferinValidateorderBrowsePost()`
- **Breaking:** Rename `WebApiModulesWarehouseContractContainerContractDocument`
  (and its `PostRequest` / `PutRequest` variants) to
  `WebApiModulesContainersContainerContractContainerContractDocument`
- Add endpoints for cancel reasons, user profile shortcuts, S3 processing
  service settings and logs, the Amazon Web Services plugin, loss and damage
  orders from repairs, mass-retiring repair items, and sending a test email
- Include `pubspec.yaml` in build sources so json_serializable can verify the
  `json_annotation` dependency

## 9.0.1

- Generate a flat `operator ==` on models, so web builds no longer nest hundreds
  of levels deep. Fixes Flutter web apps failing to load in Gecko 161 with "too
  much recursion" ([#2](https://github.com/point-source/dart_rentalworks/issues/2)).
  Equality results are unchanged.

## 9.0.0

- Update swagger specs for RW v2026.1.009
- Refactor / fix test suite

## 8.0.0

- Update swagger specs for RW v2026.1.004
- Add Undocumented API support

## 7.0.0

- Update swagger specs for RW v2026.1.002

## 6.1.0

- Update SDK constraints and dependencies

## 6.0.0

- Fix auth token interceptor
- Accept baseURL as String
- Refactor interceptors
- Update SDK and swaggers
- Update dependencies, resolve analysis errors

## 5.0.1

- Remove 'meta' dependency
- Downgrade 'collection' dependency to 1.17.0

## 5.0.0

- Update swagger specs for RW v2019.1.2.241
- Upgrade dependencies

## 4.0.0

- Update swagger specs for RW v2019.1.2.882
- Upgrade dependencies
- Add ICode change tests

## 3.0.0

- Update home.swagger to support RW v2019.1.2.216A
- Upgrade dependencies
- Fix tests for new version

## 2.1.1

- Manually fix /pricing/{inventoryId} endpoint

## 2.1.0

- Add new Pages api and service
- Updated generated code (for RW version .195)
- Updated dependencies
- Add more tests

## 2.0.0

- Updated swagger spec for 'home' module

## 1.3.1

- Enable all rentalworks services
- Enable overriding chopper error converter

## 1.2.1

- Correctly report invalid user or password when attempting to fetch jwt

## 1.2.0

- Fix /quote/browse request (null cast to Object failure)
- Do not include null fields when serializing

## 1.1.0

- Add interceptor to fix query param encoding of custom param models

## 1.0.0

- Initial version, created by Stagehand
- Generated from RentalWorks openapi specs
