Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5313606A31D
	for <linux-firmware@archiver.kernel.org>; Wed,  9 Dec 2026 11:42:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id A56581F00936; Wed,  9 Dec 2026 11:42:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816574;
	b=zfFAYwWjRauOeocKWIc8tpuVcsY54TCfqnfi8KBzXwm1VGq0uFYIYEQq/3osBycLQ8va
	 FQnlENvfb4byLNG4LhygtDbm4Z0EDtSxhDJKFaAUSJwNdEDC213TUE/Ur6Mhmi0My2eAd
	 w+tAMEgsxpbDkIL2vFOGWJqiTb/4c8YSmXbLkEpU7ZDLOJknikcbPkfhAGR1vWDY3u57O
	 1erZWYTzvteFxg4fQAyFWyT4YHEs19xkMX6VD24y8rsijVdGlZeKXi3JDpuNdXDnn+euL
	 V+4v7RT/Hc5+rfKEoCtm/qmyBp9Z3m7ENOt2wYGav7m0UC9yPb2DzyMIj3Bnq/3wZyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816574;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=4lel1qVQVo0nqgCfqns8pAvuw7P30TjnfNDhVdByYSw=;
	b=KS1BrJVEcEM2fne8E2IZ4yao2HBmnPph8hNmlPj+GI/IwqEvgLLn41fDW1mzd5RHUauY
	 O3a5ojvSeAz2quZBbnw+Yv4cAre3Ld0lAirRPy0gTitw+QXpkABB5i5mkur1Sb5LApD2F
	 5kIeY9bwzaWcQdj+0gQ8U8+gWmfc9nJGUkqj/XYtF50nqcfNgrjCik9Vt+T9BY+WEO4Ys
	 UoZPv/kO8F6s9CqiuKtIqJvIDBQ9JKt2cO85tnAvbRTuOJD9BXcc61R1Ho6zKbF7OwLEL
	 jpIp1Y7pSrgtgA2VX6cse6pOV/No/cKaCsJztkhV/cEuTCjS25Mdb+INqdrPkNxK4WA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0CCA51F0092B
	for <linux-firmware@kernel.org>; Wed,  9 Dec 2026 11:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 0CCA51F0092B
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbETU-000000000iY-0xan
	for linux-firmware@kernel.org;
	Wed, 09 Dec 2026 11:42:52 +0000
Date: Wed, 9 Dec 2026 11:42:50 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: linux-firmware@kernel.org
Subject: [PATCH 3/3] check_whence.py: add --list-licenses
Message-ID: <4a34621f3e21907683b2cee64357c23b0caee07a.1796600803.git.daniel@makrotopia.org>
References: <cover.1796600803.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cover.1796600803.git.daniel@makrotopia.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A packager that splits linux-firmware into several packages needs the
licence of each file to label its packages, and has to re-implement the
section rules of WHENCE to get it. Print it from the script that already
parses WHENCE: with --list-licenses, check_whence.py prints one
tab-separated line per File and RawFile entry with the path, the
SPDX-License-Identifier of its section and the LICENSES/ files its
Licence line names. A field is empty where WHENCE does not give it.

The lookup of licence files and the unquoting of names move into helpers
shared with the existing checks, whose results are unchanged.

Assisted-by: LLM
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 AGENTS.md       |  3 ++
 check_whence.py | 99 +++++++++++++++++++++++++++++++++++++++----------
 2 files changed, 82 insertions(+), 20 deletions(-)

diff --git a/AGENTS.md b/AGENTS.md
index ca312e5b..ae883f26 100644
--- a/AGENTS.md
+++ b/AGENTS.md
@@ -155,6 +155,9 @@ check and it reports a phantom mismatch.
   (`make dedup`).
 - `build_packages.py` — builds `.deb`/`.rpm` (`make deb` / `make rpm`); templates
   in `contrib/templates/`.
+- `check_whence.py --list-licenses` — prints the SPDX identifier and the
+  `LICENSES/` files `WHENCE` gives for every `File:` and `RawFile:` entry, one
+  tab-separated line per file, for packagers that split the tree.
 - `make dist` — builds a release tarball.
 - `contrib/process_linux_firmware.py` — maintainer-side processing helper.
 
diff --git a/check_whence.py b/check_whence.py
index 7f33aec6..6dc90867 100755
--- a/check_whence.py
+++ b/check_whence.py
@@ -1,9 +1,26 @@
 #!/usr/bin/env python3
 
-import os, re, stat, sys
+import argparse, os, re, stat, sys
 from io import open
 
 
+def unquote(name):
+    return name.replace(r"\ ", " ").replace('"', "")
+
+
+def list_licence_files(line):
+    match = re.match(r"Licen[cs]e: (?:.*\bSee (.*) for details\.?|(\S*))\n", line)
+    if not match:
+        return
+    if match.group(1):
+        for name in re.split(r", | and ", match.group(1)):
+            yield "LICENSES/" + name
+    elif match.group(2):
+        # Just one word - may or may not be a filename
+        if not re.search(r"unknown|distributable", match.group(2), re.IGNORECASE):
+            yield "LICENSES/" + match.group(2)
+
+
 def list_whence():
     with open("WHENCE", encoding="utf-8") as whence:
         for line in whence:
@@ -15,21 +32,8 @@ def list_whence():
             if match:
                 yield match.group(1)
                 continue
-            match = re.match(
-                r"Licen[cs]e: (?:.*\bSee (.*) for details\.?|(\S*))\n", line
-            )
-            if match:
-                if match.group(1):
-                    for name in re.split(r", | and ", match.group(1)):
-                        yield "LICENSES/" + name
-                    continue
-                if match.group(2):
-                    # Just one word - may or may not be a filename
-                    if not re.search(
-                        r"unknown|distributable", match.group(2), re.IGNORECASE
-                    ):
-                        yield "LICENSES/" + match.group(2)
-                        continue
+            for name in list_licence_files(line):
+                yield name
 
 
 def list_whence_files():
@@ -37,7 +41,7 @@ def list_whence_files():
         for line in whence:
             match = re.match(r"(?:RawFile|File):\s*(.*)", line)
             if match:
-                yield match.group(1).replace(r"\ ", " ").replace('"', "")
+                yield unquote(match.group(1))
                 continue
 
 
@@ -50,6 +54,45 @@ def list_whence_license_refs():
                     yield name
 
 
+def list_whence_licenses():
+    """Yield (file, SPDX identifier, licence files) for every File and RawFile.
+
+    A file takes the licence of the Licence line that closes its section and
+    the SPDX-License-Identifier line following that line. Either is empty
+    where WHENCE does not give it.
+    """
+    sections = []
+    files = []
+    closed = None
+
+    with open("WHENCE", encoding="utf-8") as whence:
+        for line in whence:
+            match = re.match(r"(?:RawFile|File):\s*(.*)", line)
+            if match:
+                files.append(unquote(match.group(1).strip()))
+                closed = None
+            elif re.match(r"Licen[cs]e:", line):
+                closed = [files, "", list(list_licence_files(line))]
+                sections.append(closed)
+                files = []
+            elif line.startswith("-----"):
+                sections.append([files, "", []])
+                files = []
+                closed = None
+            elif line.startswith("Driver:"):
+                closed = None
+            elif closed:
+                match = re.match(r"SPDX-License-Identifier:\s*(.*)", line)
+                if match:
+                    closed[1] = match.group(1).strip()
+                    closed = None
+
+    sections.append([files, "", []])
+    for files, spdx, licences in sections:
+        for name in files:
+            yield (name, spdx, licences)
+
+
 def list_links_list():
     with open("WHENCE", encoding="utf-8") as whence:
         for line in whence:
@@ -57,8 +100,8 @@ def list_links_list():
             if match:
                 linkname, target = match.group(1).split("->")
 
-                linkname = linkname.strip().replace(r"\ ", " ").replace('"', "")
-                target = target.strip().replace(r"\ ", " ").replace('"', "")
+                linkname = unquote(linkname.strip())
+                target = unquote(target.strip())
 
                 # Link target is relative to the link
                 target = os.path.join(os.path.dirname(linkname), target)
@@ -227,5 +270,21 @@ def main():
     return ret
 
 
+def list_licenses():
+    for name, spdx, licences in list_whence_licenses():
+        sys.stdout.write("%s\t%s\t%s\n" % (name, spdx, " ".join(licences)))
+
+    return 0
+
+
 if __name__ == "__main__":
-    sys.exit(main())
+    parser = argparse.ArgumentParser(description="Check WHENCE against the tree")
+    parser.add_argument(
+        "--list-licenses",
+        action="store_true",
+        help="print file, SPDX identifier and licence files of every "
+        "File and RawFile entry, tab separated, instead of checking",
+    )
+    parser.add_argument("files", nargs="*", help=argparse.SUPPRESS)
+    args = parser.parse_args()
+    sys.exit(list_licenses() if args.list_licenses else main())
-- 
2.56.1
