// SPDX-FileCopyrightText: Copyright Tanuvintech
// Tanuvintech code, not derived from flutter_thingsboard_app.

/// Whether [url] belongs to the Tanuvintech server [endpoint] (same scheme, host and port).
bool isSameOrigin(Uri url, Uri endpoint) =>
    url.scheme == endpoint.scheme &&
    url.host.toLowerCase() == endpoint.host.toLowerCase() &&
    url.port == endpoint.port;
