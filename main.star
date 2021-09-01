#!/usr/bin/env lucicfg
# Copyright 2021 The Chromium Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

# Enable LUCI Realms support.
lucicfg.enable_experiment("crbug.com/1085650")

lucicfg.config(
    config_dir = ".",
    tracked_files = ["*.cfg", "!tricium-prod.cfg"],
)

luci.project(
    name = "chromiumos",
    acls = [
        # Configs are publicly readable.
        acl.entry(
            roles = acl.PROJECT_CONFIGS_READER,
            groups = "all",
        ),
    ],
)
