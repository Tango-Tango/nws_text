# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.2.0] - 2026-12-19

### Added

- Support for XML-normalized WMO double-spaced line endings (`\n\n`) from live NWWS-OI feeds, for
  both text bulletins and `CAP*` bulletins, and for `NwsText.parse_narrative/1`. `TextProduct.raw_text`
  stays unchanged, and single-`\n` paragraph breaks are preserved.
- RFC 3339 `-00:00` timestamp support in CAP 1.2 XML (`sent_at`, `effective_at`, `onset_at`,
  `expires_at`).
- Full CAP 1.2 extraction on `NwsText.Model.CAP` (`source`, `scope`, `note`, `codes`),
  `NwsText.Model.CAP.Info` (`language`, `category`, `response_type`, `urgency`, `severity`,
  `certainty`, `effective_at`, `onset_at`, `expires_at`, `sender_name`, `headline`, `description`,
  `instruction`, `web`, `parameters`), and `NwsText.Model.CAP.Area` (`polygons` converted from
  `lat,lon` to `{lon, lat}` `%Geo.Polygon{srid: 4326}`).

## [0.1.1] - 2026-10-19

### Fixed

- A bulleted narrative section, such as `* IMPACTS...`, now keeps unindented paragraphs that sit
  between it and the next bullet, for example a second flood stage impact.

## [0.1.0] - 2026-10-16

### Added

- `NwsText.parse/2` parses one NWS text product with an explicit UTC reference time: WMO header,
  AWIPS ID, product and WMO times, ordered segments, UGC codes with expiration, operational and
  hydrologic VTEC, `LAT...LON` polygons, `TIME...MOT...LOC` motion, impact tags, headlines, and
  embedded CAP 1.2 XML.
- `NwsText.parse_narrative/1` parses headlines, impact tags, and labeled sections from product text
  without a WMO header.
