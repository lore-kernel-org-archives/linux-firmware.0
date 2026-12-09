Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FCD606A334
	for <linux-firmware@archiver.kernel.org>; Wed,  9 Dec 2026 01:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=NRARcRT6
Received: by smtp.kernel.org (Postfix)
	id 4D5341F00A10; Wed,  9 Dec 2026 01:55:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796781356;
	b=Ya+yUpfDjlH1jvC0oaho+0X95Xc317WQgBfd16V6wV37VdqvMijbuLxHLs93zy/TS8Hp
	 0VDf33I/Ow3DW0HclUtzLfnguwz54nwaYBOoE/ZT8FlNdiR8I7TmXusgiON/1sQVoJajk
	 aQaxP8P70h/IXIUZ4NrTvVFLQ82Plq+9GhMQVfmtNcdfxdikdQWhIrXGSrja827y2V1eP
	 E8Sld7eIwiXkMI2BCST8VOZMHhnzYftU7eytvZ3ViwSf8ZbLzX9QdFNl+B7Lc6b0bWD/K
	 ca31ik7N3wfHQVd5IMj0ejYNmRulumv/Szwr1rc5JENf3MainU4VrFXRi9oftDSGF3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796781356;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wgi/bnJbwgkcDIOeuIVSrTMxv91dbqqs0my6uS0W0MA=;
	b=CwI4EkQKiu1swGnuzbj7qAeqGDbovaXVM+wjbnjrpKBtK8rF+NxzYEO0KKx4FMPh45n3
	 MjAB5ozl9XE1MKJpsPysiYDGkOMyZa2mTlidgWDNPDtPgH1QAEGbluKksLhoNzpu2up3c
	 XRgkg8eC9o9pHU8rpfvg9wGCsHmNtiZCSp81zJvO8skHphfCr3o42B0OVxjWiM4Q8D55E
	 04ul6vT536HTHVoK7J9os0lXvWm3wgXChVkalNYD8wkgIfSZIzme331J0m4emcbVrbxAK
	 9XMpCrFHEswiDXrkdtsSLjDaa/NODR/99uJi4xaXc60cUJBcBVChpEnz1hlWWVZXIhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=NRARcRT6;
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.kernel.org (Postfix) with ESMTP id 9FFF91F00A07
	for <linux-firmware@kernel.org>; Wed,  9 Dec 2026 01:55:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=NRARcRT6
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 9FFF91F00A07
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=wgi/bnJbwg
	kcDIOeuIVSrTMxv91dbqqs0my6uS0W0MA=; b=NRARcRT636Ldve2PBCNcYgl9jb
	qNq3eXbnm3v250O6XX5o9j47WHRcfIHBqLf4KnJw5T1fgrfrIHz57Dndapbu/8+U
	d0Ogmlt7IV3zRnW+QNHYCpIkupuFrAt2qAWx3VGDtu6KLXIMiEbsgWhEsrtsvKlF
	xarHi95914n/nZaVA=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAHbiIetRhr0g5BAQ--.3599S2;
	Wed, 09 Dec 2026 09:55:42 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: linux-firmware@kernel.org
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] qcom: add audioreach tplg for Lenovo Legion Y700 Gen4 (TB322FC)
Date: Wed,  9 Dec 2026 09:55:42 +0800
Message-ID: <20261209015542.2776979-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:3pYKCgAHbiIetRhr0g5BAQ--.3599S2
X-Coremail-Antispam: 1UD129KBjvJXoWxuF1xXr45Kr47JFW3Kry5twb_yoWrKw1rp3
	4xAFsruw40gwnrAFn7GFWjq395tr1qkas8Kr4DJa4SkrWrAr1Dt3Z0k3sYk343Gw10gas8
	J3yDXFyjvr9rJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUy2b7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2Ij64vIr41l4I8I
	3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxV
	WUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAF
	wI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcI
	k0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j
	6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jnNVgUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREPB2sXQaNxMAAksj
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Built from linux-msm/audioreach-topology at
993a17dcb672357998a463a73f120064d6c74f4f, the last upstream commit
that reproduces this binary byte for byte with m4 + alsatplg.

The kernel asks for qcom/<card driver_name>/<card name>-tplg.bin, which
on this board is qcom/sm8750/Lenovo-Y700-Gen4-tplg.bin, so ship the file
under the model path and provide that name as a Link.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 WHENCE                                         |   2 ++
 qcom/sm8750/LENOVO/TB322FC/audioreach-tplg.bin | Bin 0 -> 18236 bytes
 2 files changed, 2 insertions(+)
 create mode 100644 qcom/sm8750/LENOVO/TB322FC/audioreach-tplg.bin

diff --git a/WHENCE b/WHENCE
index 69f3a7c..aa30ca3 100644
--- a/WHENCE
+++ b/WHENCE
@@ -10997,6 +10997,8 @@ File: qcom/sm8650/ayaneo/ps2/SM8650-APS2-tplg.bin
 File: qcom/sm8650/SM8650-HDK-tplg.bin
 File: qcom/sm8650/SM8650-QRD-tplg.bin
 File: qcom/sm8650/SM8650-MTP-tplg.bin
+File: qcom/sm8750/LENOVO/TB322FC/audioreach-tplg.bin
+Link: qcom/sm8750/Lenovo-Y700-Gen4-tplg.bin -> LENOVO/TB322FC/audioreach-tplg.bin
 File: qcom/sm8750/SM8750-MTP-tplg.bin
 File: qcom/sm8750/SM8750-QRD-tplg.bin
 File: qcom/x1e80100/LENOVO/21N1/X1E80100-LENOVO-Thinkpad-T14s-tplg.bin
diff --git a/qcom/sm8750/LENOVO/TB322FC/audioreach-tplg.bin b/qcom/sm8750/LENOVO/TB322FC/audioreach-tplg.bin
new file mode 100644
index 0000000000000000000000000000000000000000..ef5556029d12742a27695f30d7b3605b72beb738
GIT binary patch
literal 18236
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
JWGEJ^{{TaQwkZGr

literal 0
HcmV?d00001

-- 
2.53.0

