Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E60606A32F
	for <linux-firmware@archiver.kernel.org>; Wed,  9 Dec 2026 11:42:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id B91671F00A04; Wed,  9 Dec 2026 11:42:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816540;
	b=F+TPmRzZYkMLhda+nh5C4RUSCDk+TFrRfVXce8wzzgtGZH3A45ry/GgUmKgdCr2/RvAo
	 883Dk2cCnvIGdm3GiIweAMAxL0hRtGH6B7XrtJeC7Muf3KLa/CsCOSSZ0BlEGueIxL8fz
	 PeA1uOPafcN8PNXEGEnLFHI1pBw85gnxnDeQIcHFsHYxTlxbySLn+Mi0SbiY13oqLJC6P
	 48SWePq2wrZMWmJNXQazocNFtrng+F3kpkijPyiGvelmBzorBTwOnnmDVn7nVao0Q5cIJ
	 u04UJDS2jVYofGOBvH1BSKt1twmJM39YV/3Een6+KwaH57TctSj2TlvzPNJuBv67IpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816540;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RgqRn5p/uI4vCigwYxczg2xPyafHBMxMdKEwT2ys3Sc=;
	b=LYhhISwuHzseV/60aPCPZnZdpCUC7cvRpG4JMJ9aP65IjaBc1SmbHZw2Z/xx87RtAFYy
	 ZWUmKmb4sD5QxTq2v9hNMzqM+diuoljqwHOLpk9syBSYqwUps77/q2ro5BIuR92j8MC5q
	 1AIauX1lmAqlKL8PdPUuyScZdwT3oDVOfjZHHfb/6V80IQsiy7uYnlegBVzjujKWCDUJ6
	 zft+92OoZJink2VRT0+glQqA+FvBsm+W3To46KtTRfYJBCIiZj9HIuAISqH2q0ef6xT8v
	 psptReE48tgCwpjEDumsAtb9nt877oLEjUTBs2l0Zb8NHQU2KYwr7T4PHGlcd4pBG+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 465AA1F0092B
	for <linux-firmware@kernel.org>; Wed,  9 Dec 2026 11:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 465AA1F0092B
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbESw-000000000fw-1rGX
	for linux-firmware@kernel.org;
	Wed, 09 Dec 2026 11:42:18 +0000
Date: Wed, 9 Dec 2026 11:42:15 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: linux-firmware@kernel.org
Subject: [PATCH 2/3] check_whence.py: check the LicenseRef identifiers
Message-ID: <cb52116f08012c21c89f9f228c01a4546d8688a9.1796600803.git.daniel@makrotopia.org>
References: <cover.1796600803.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796600803.git.daniel@makrotopia.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SPDX allows only letters, digits, "-" and "." after "LicenseRef-", and
an identifier copied from the name of a licence file easily contains
another character. Report every LicenseRef identifier on an
SPDX-License-Identifier line of WHENCE that has one.

Assisted-by: LLM
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 check_whence.py | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/check_whence.py b/check_whence.py
index 656e6008..7f33aec6 100755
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
@@ -134,6 +143,11 @@ def main():
         sys.stderr.write("E: %s listed in WHENCE twice\n" % name)
         ret = 1
 
+    for name in sorted(set(list_whence_license_refs())):
+        if not re.fullmatch(r"LicenseRef-[A-Za-z0-9.-]+", name):
+            sys.stderr.write("E: %s is not a valid SPDX identifier\n" % name)
+            ret = 1
+
     for name in set(file for file in whence_files if os.path.islink(file)):
         sys.stderr.write("E: %s listed in WHENCE as File, but is a symlink\n" % name)
         ret = 1
-- 
2.56.1
