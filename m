Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAAB606A31A
	for <linux-firmware@archiver.kernel.org>; Thu, 10 Dec 2026 19:18:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id 6FB6E1F00936; Thu, 10 Dec 2026 19:18:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796930335;
	b=1F5SQ3HhGKgQLjqETZR7UgaFnsYC1akzbUUvbVF+YY/DGnaqL4pbFYqv3rcww4ATOIGI
	 /fn5q6GSLovIxajGCBk+7/BInWynYCd7ypjFQkJ6IrNwIBdFLA0ephUd1p6yBY4S1o+Ad
	 PE1qL+bAO1dNtuMvvKu4Lhmi+GDWBIY6jL4R8FXOLXPbOHgW82rbeqxljmXE0u9nKlKLC
	 hkkgM/bO/tyY/nczJgREKyYMiMOeu9/8dV8vQS5+cwB9zY8DQBRCxw9Ddk6uHjqgrdrXE
	 7hrT1dBu7825uUwkdHVfLJ1VB0iTLZMwb7P599TwC7NGIBBhq5QgdBrOSqW5kSv6AsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796930335;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YnCEVVQNwf9xOLHZGaOF0D1SZI3RPobCWBn8w8nauPQ=;
	b=Z0sCWawzNBiAiuVSCxgTpm8MgJcb6nYlOnkGWowSmt7U5kA7nN4+YMvL+SsojsFOvN+H
	 8jiSX12/tmIc68h+6cnYjaWiB4p39dqEoN0EMX1v/1NgI+Sdj+xUzi+70C2QrGGEatLbw
	 1nKUQG5pbfFxRqYvm/I3qysrt1WNywYCfkgMGVOm5/gWaIah0eqXubOdYmJjJCiucFiCn
	 MQBSTGL5ped70YTAgZavMLWj/VpN8uysiuEP0t1xtjt7wNWmzN9YlYlss3RE9DEAheDn9
	 xg+Lfm/lcR2BKn+ptMuHsRBRXHI7miFIgO3Vaaa5E97XQNwS8DCJa0mYzKAr8A96J4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE4081F0092B
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 19:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org EE4081F0092B
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbi4L-000000006FV-0oDn;
	Thu, 10 Dec 2026 19:18:53 +0000
Date: Thu, 10 Dec 2026 19:18:51 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: linux-firmware@kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH v2 2/3] check_whence.py: check the LicenseRef identifiers
Message-ID: <3ab6c0b5c26a3bbcecc976145f1112b589c4a99d.1796930126.git.daniel@makrotopia.org>
References: <cover.1796930126.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796930126.git.daniel@makrotopia.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SPDX allows only letters, digits, "-" and "." after "LicenseRef-", and
every LicenseRef identifier in WHENCE is "LicenseRef-" followed by the
name of the licence file under LICENSES/. Report an identifier on an
SPDX-License-Identifier line of WHENCE that contains another character,
and one that names no file under LICENSES/.

Assisted-by: LLM
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2: also report an identifier that names no file under LICENSES/

 check_whence.py | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/check_whence.py b/check_whence.py
index 656e6008..ce8c6e84 100755
--- a/check_whence.py
+++ b/check_whence.py
@@ -41,6 +41,15 @@ def list_whence_files():
                 continue
 
 
+def list_whence_license_refs():
+    with open("WHENCE", encoding="utf-8") as whence:
+        for line in whence:
+            match = re.match(r"SPDX-License-Identifier:\s*(.*)", line)
+            if match:
+                for name in re.findall(r"LicenseRef-[^\s()]*", match.group(1)):
+                    yield name
+
+
 def list_links_list():
     with open("WHENCE", encoding="utf-8") as whence:
         for line in whence:
@@ -134,6 +143,14 @@ def main():
         sys.stderr.write("E: %s listed in WHENCE twice\n" % name)
         ret = 1
 
+    for name in sorted(set(list_whence_license_refs())):
+        if not re.fullmatch(r"LicenseRef-[A-Za-z0-9.-]+", name):
+            sys.stderr.write("E: %s is not a valid SPDX identifier\n" % name)
+            ret = 1
+        elif git_files and "LICENSES/" + name[len("LicenseRef-") :] not in git_files:
+            sys.stderr.write("E: %s names no file in LICENSES/\n" % name)
+            ret = 1
+
     for name in set(file for file in whence_files if os.path.islink(file)):
         sys.stderr.write("E: %s listed in WHENCE as File, but is a symlink\n" % name)
         ret = 1
-- 
2.56.1
