Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9222606A31D
	for <linux-firmware@archiver.kernel.org>; Mon,  7 Dec 2026 04:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtp24fCr
Received: by smtp.kernel.org (Postfix)
	id D3DD41F00A07; Mon,  7 Dec 2026 04:02:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796616160;
	b=qABZaKg/a++8yOEwBD9Pwsow9BISmbQQ0DH/mE4CUtbiVqyBJO8rlZ0PjCLcelMboMnW
	 M7m5hcPg1LN846WDVHAQ803KNxCTrlzsUfb2mdiSfwsbYrBWU6PE7KiX75ZBPifASlFWc
	 flLFzq1DCEl+FSLRBXZHZOLsEoALuEcZa8++gasx/VJNnpjsL6pEIrvTcAD0AWJi+1DLH
	 UCGqyuPe2NKJaWzf0IZmbsl+r4fwQQuCc8mvEf0sNXIS/owDMzaEabkh05KUxQfhqHyeE
	 CnbOulVuMnRMLcxU/EN7bBiD3eo0uFTBZryAzAqO0qdPbyYyIsQNfQH1lJndlDdtbjQ==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796616160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Ho5izZ47RYGwxXzCDe+PldM798GMPvocfYdiVPZMHXQ=;
	b=usNbBT56eTxEd4vNv/lLQFeh4MMVcfe2SAM6Wa+uVKniFsP9i0rdS8avINiR5OZMXgE1
	 cpHoS1lykRugNddyfzpaLhLKMRFIpY21frE+w47eZ424x+Km/mkWci+MBbDwP+NOUj6Yl
	 +KBtMyoMnOuA15HH1mxEtxeXlokEb/D4YJPOBW/WHJY7jSnkX3+qtIT6KAoNvRxXwwMyE
	 8COA5+wuYYqUbSMIbLKXU17d5Ik5Qnq0VMdygSyY7MzfvBMLZICCQ6kvqaveklwUNTyRK
	 IkFPHGAX3075Jx55mrWAPL4SwP2RtB9Lq4AO311zhxTzMgdTQRB5tL/5mcWEzIKxpeg==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtp24fCr;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 40E951F0093B
	for <linux-firmware@kernel.org>; Mon,  7 Dec 2026 04:02:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtp24fCr
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 40E951F0093B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ad099391dso1380389eaf.3
        for <linux-firmware@kernel.org>; Sun, 06 Dec 2026 20:02:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796616159; cv=none;
        d=google.com; s=arc-20260327;
        b=WyIrzihF+UKT+3WWXCFyVvjQB6xyS0yNn/2R6XF71BrfjWEhJ3VkEqehtcv/ZJHKhJ
         UPqeGlLde0Y+wPPV0fbEjLBpx45XBY6sxj1vu8/hW7rQAyNxQZPcDLdU5zeEAAnP5K3A
         fqqLwEwkgCK2Ya9zcvwKipCQIvMfdAVj0s4ffxM6rq3cqdqAD9du+63FquXPc8DuqG15
         m/ip//0+q6KoQ9ppRYl+uTjuKI1by7e9KXeS7c9duxsuiTGrA+eZH3H4trz58mKIdwxl
         8koIdiEjtX25oDSEvH/X838Rg441jT5fosjZz17fBXuwb/HZ8sXPCsIwRV3sU3rNSIAU
         rTfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Ho5izZ47RYGwxXzCDe+PldM798GMPvocfYdiVPZMHXQ=;
        fh=S+JFXVYL4wuzbbjO4ncYVfiRy5w7PBf3BikQgUdEXtc=;
        b=SjFBCRPJg2lJGTCGjbbjfOViApkRa/oxWyX/XUivO3UO4y44Djve/UBtnBH8DtXStP
         VRQOucFygV/THpTwI34pb1Pt2Dix6feSpv5l1DVc39c9D/EFmRs3X9REJ0N5uMiI6prl
         1jhEtJm59hXzSk9AdTjaw9IK41yZFmgrWBviiiaylmme9fPXRjCqQrkKyJEZBbJWrepr
         uH2GYWvjn6wQliX/99IHdpXSiOGjC9dpGUzrOXrbkE0d/yWz3tV9jJmcYjM9GcpARd/d
         Q25W1sqAWxU7ZcBSb/8Hw1kbZkWpXze2H2gih3gOKv2oEUo6/P1eeGvECWrKwUMzlTx/
         NwGA==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796616159; x=1797220959; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ho5izZ47RYGwxXzCDe+PldM798GMPvocfYdiVPZMHXQ=;
        b=wtp24fCr+X/b7f3HzTTw6zd/xujWRu0NTNtnvBc14hg0DlZEmfoDtUFpYxFk4TLzpb
         LXt/ks0lqxZ3eQinLU1ZijJ8pcSC1xQkpXMFr1H6MYwCeJ7SLXE3hHZonlu8BLmsU8jB
         k5F4VqBAs3neVO76s4OKDLc6RqQBRO60X6sDWd5MzBcpPnfq0IGC7NXImRqIUxJ4uros
         lmk3FYcKr13Q+KgDe1KUd/Y9vgAdXbhG8InB07v1thejRO8ilsE1NHFp3Dj23ZI1RP81
         JUycpyELWxvnOGryvsaDApIEjIxuq+dw9dJqIzxdpfHmdRPS5Qu0QOveR1Bc2ttpqS9e
         Vu1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796616159; x=1797220959;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ho5izZ47RYGwxXzCDe+PldM798GMPvocfYdiVPZMHXQ=;
        b=XaNc3hQdjnV4U1UDXzGY37a5valtLM+It8iZ4k7awPVUFrTxucIrbGqsMw5zhx87mK
         HILSWdPmShI9q3XvluwT1xICXZxHXX4pyRRSJoZ5VZT7xwqfWhKVqc6SspeSnnx8jeZU
         nl1aU+JOdNNcYAmoCCOkUM1ntesSBSyHq7tloo0umOgWs30A0lh0oG9Vt5GBNZ/5XJ40
         1HqgR+IJcY1FgunbRs/p8Y2cYU/uqKCrbyMA1l5e2725ErfKnfWCGQtnm4ZpphPETCg+
         YlLQ4qiv1jrLv0RFvBCRxXci4JV6C6jcBJuEHSnm/mIqSjKUPwWI0rUBLZUz2Yu1WWzr
         nH1Q==
X-Gm-Message-State: APuU4Z+N2pe/dXY0vqvZjDBygU3g4tOb+yku9WpbKJfEadIk1ylFZQfo
	WrlDF7sdA4LZJ7AmsOOO4KyIjGwE4yyH7s+EHxoGKre0lJoUucLNRrZk2i0nBYBYXNyz/4yXPZz
	MWBrH6R6wlmyX1EIyBo4h2SKtEM3Bi347xFP2Cc0=
X-Gm-Gg: AZFdTZeOAzGGx8qo5bmS0YZY1/64/oBtACx4tFTXoeyRUXvAuZmPHlWT9WLmCggHjcy
	61smTpYCqEhpoigRnz7Ss++WbjfAvBfo+tPcA2coWH6YNtZmg8OcilC32geBnxbqrV/EbN1ZFEQ
	EI0NfqZWai8VnTJX21lmAJUzBdFWb2rzfDxbSUobCRFnGCGjLi8c0IU/9HzTjQFsYi6HbEQ49Ky
	OaqO5R/laXT8J8aHCIcDydYOf9gviRDCsCoaC62PcxvCqN/AP5u8ad8fCtCtiKApPOZLMp/b/Uf
	Wf+dUKh+3QqjL15NBB2gb/pWIciy/xMaM0EH4NNMFT/m2O5Y4/aGAxZj1c3TqaRTnAjv+nJ0Ukd
	+SOWkKmnl6xjjgDbozmJ6++Wgfv8b6QJ5XZ9o
X-Received: by 2002:a05:6820:c7c3:b0:717:da:ba2d with SMTP id
 006d021491bc7-71bf2098c88mr4464530eaf.42.1796616159157; Sun, 06 Dec 2026
 20:02:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Simon-Pierre Allaire <sp.allaire93@gmail.com>
Date: Sun, 6 Dec 2026 23:02:28 -0500
X-Gm-Features: Aa3M54o3iNVb6LQKI3TXFRdEcZPAFPVFZhs9ps4RdZExA_cO5VypNQuQVACyPQ4
Message-ID: <CAD-QbAjm1E_rFbJkcFYoHKm9fsiX81uSs0Lwq9GfU0u10ZuHTQ@mail.gmail.com>
Subject: Request: Lenovo ISH firmware for ThinkPad X9-15p Gen 1 (PTL, 21VV)
To: vsankar@lenovo.com
Cc: linux-firmware@kernel.org
Content-Type: multipart/alternative; boundary="000000000000f6e3f80662034b80"
X-Spam-Status: No, score=1.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000f6e3f80662034b80
Content-Type: text/plain; charset="UTF-8"

Hi Vishnu,

Thanks for upstreaming the Lenovo ISH images. Could the ThinkPad X9-15p Gen
1 (Panther Lake, MT 21VV) get one too? linux-firmware has no image for it
yet, so the kernel falls back to the generic intel/ish/ish_ptl.bin, which
the ISH rejects:

intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 failed 10

and the sensors behind the ISH (human presence, hinge, ALS) never appear.

The image from Lenovo's own Windows package works:

   - Package: "Intel Integrated Sensor Solution" n4qhi16w_v2.exe
   (v5.8.56/57, 2026-03-10), from
   https://download.lenovo.com/catalog/21VV_Win11.xml
   - File: Lenovo/FwImage/0004/ishS_SI_5.8.1.7779.bin
   - Size 780800, sha256
   e6b42bc5c0cd4814c92890501ca17126595589ad54a7260f7047598b7eb67264

Installed as intel/ish/ish_ptl_53c4ffad_126d57fb.bin:

   - 53c4ffad = crc32(sys_vendor "LENOVO")
   - 126d57fb = crc32(product_sku "LENOVO_MT_21VV_BU_Think_FM_ThinkPad
   X9-15p Gen 1")
   - (c7fe11ef = crc32(product_name "21VVCTO1WW"), if a product_name link
   is preferred)

Result on kernel 7.0.0-44-generic (Ubuntu 26.04), BIOS N4QET38W (1.17):

ISH loader: load firmware: intel/ish/ish_ptl_53c4ffad_126d57fb.bin
ISH loader: firmware loaded. size:780800
ISH loader: FW base version: 5.8.1.7779
ISH loader: FW project version: 1.0.0.13192
ish-hid ...: [hid-ish]: enum_devices_done OK, num_hid_devices=2

The human presence sensor reports correctly through hid-sensor-prox / IIO,
and has worked on every boot since I installed it on 2026-12-04 (used to
dim and lock when away), including across suspend/resume.

A WHENCE entry along the lines of the T14s 2-in-1 Gen 2 one would cover it,
e.g.:

File: LENOVO/ish/ish_ptl_lenovo_X9-15p_gen1_5.8.1.7779.bin
Link: intel/ish/ish_ptl_53c4ffad_126d57fb.bin ->
../../LENOVO/ish/ish_ptl_lenovo_X9-15p_gen1_5.8.1.7779.bin

Happy to test a submission and give a Tested-by.

Thanks,
Simon-Pierre Allaire

--000000000000f6e3f80662034b80
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p>Hi Vishnu,</p>
<p>Thanks for upstreaming the Lenovo ISH images. Could the ThinkPad X9-15p =
Gen 1 (Panther Lake, MT 21VV) get one too? linux-firmware has no image for =
it yet, so the kernel falls back to the generic intel/ish/ish_ptl.bin, whic=
h the ISH rejects:</p>
<pre><code>intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 failed 10
</code></pre>
<p>and the sensors behind the ISH (human presence, hinge, ALS) never appear=
.</p>
<p>The image from Lenovo&#39;s own Windows package works:</p>
<ul>
<li>Package: &quot;Intel Integrated Sensor Solution&quot; n4qhi16w_v2.exe (=
v5.8.56/57, 2026-03-10), from <a href=3D"https://download.lenovo.com/catalo=
g/21VV_Win11.xml" class=3D"external-link" target=3D"_blank" rel=3D"noopener=
 nofollow">https://download.lenovo.com/catalog/21VV_Win11.xml</a></li>
<li>File: Lenovo/FwImage/0004/ishS_SI_5.8.1.7779.bin</li>
<li>Size 780800, sha256 e6b42bc5c0cd4814c92890501ca17126595589ad54a7260f704=
7598b7eb67264</li>
</ul>
<p>Installed as intel/ish/ish_ptl_53c4ffad_126d57fb.bin:</p>
<ul>
<li>53c4ffad =3D crc32(sys_vendor &quot;LENOVO&quot;)</li>
<li>126d57fb =3D crc32(product_sku &quot;LENOVO_MT_21VV_BU_Think_FM_ThinkPa=
d X9-15p Gen 1&quot;)</li>
<li>(c7fe11ef =3D crc32(product_name &quot;21VVCTO1WW&quot;), if a product_=
name link is preferred)</li>
</ul>
<p>Result on kernel 7.0.0-44-generic (Ubuntu 26.04), BIOS N4QET38W (1.17):<=
/p>
<pre><code>ISH loader: load firmware: intel/ish/ish_ptl_53c4ffad_126d57fb.b=
in
ISH loader: firmware loaded. size:780800
ISH loader: FW base version: 5.8.1.7779
ISH loader: FW project version: 1.0.0.13192
ish-hid ...: [hid-ish]: enum_devices_done OK, num_hid_devices=3D2
</code></pre>
<p>The human presence sensor reports correctly through hid-sensor-prox / II=
O, and has worked on every boot since I installed it on 2026-12-04 (used to=
 dim and lock when away), including across suspend/resume.</p>
<p>A WHENCE entry along the lines of the T14s 2-in-1 Gen 2 one would cover =
it, e.g.:</p>
<pre><code>File: LENOVO/ish/ish_ptl_lenovo_X9-15p_gen1_5.8.1.7779.bin
Link: intel/ish/ish_ptl_53c4ffad_126d57fb.bin -&gt; ../../LENOVO/ish/ish_pt=
l_lenovo_X9-15p_gen1_5.8.1.7779.bin
</code></pre>
<p>Happy to test a submission and give a Tested-by.</p>
<p>Thanks,<br>Simon-Pierre Allaire<span name=3D""></span></p></div>

--000000000000f6e3f80662034b80--
