Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98AE606A31A
	for <linux-firmware@archiver.kernel.org>; Thu, 10 Dec 2026 06:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HBPZSPcZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bag1aLLh
Received: by smtp.kernel.org (Postfix)
	id B2C081F00A06; Thu, 10 Dec 2026 06:48:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796885317;
	b=ZSQ//LvTkBGIoQVdiMkq8SBUQgvWTrK0FiKLDSP9b6GENp+zGtYNO5ubpAO0QeBtxlJJ
	 Fs89SGTKXMP2nWO3MzMaxnVWdEGcgwUujTrk38yGVJ/wqSFhTBJA6FT5Qmq/DyeSxavtI
	 P6PvBxH0LanJvs1Vp/Kku9tdmxZ2esZVGrBqN1iAvIJrKpR8CKhexnbat6W3zFzSxe7/g
	 PXS6aruUwpfIUhl+u16i8YxFg6wrswJ+RCxAbBfIy1sNINp6cOJS81QdjCATIXueyKPHX
	 7vPn4Hd94xkHnDAUbpwLkaP2YDF+Obs5jPzJmJr+JuHbnd+OKY/eSz94GrWLFcT6K4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796885317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qkvWve83iFIRoFnNH5sfc9DHK+cpKGg+8+Ts1wSEPj8=;
	b=jY7BMW5FvFGMw/U7efOAiUpd9pxrzVxmA3GMBHiDytp3XItRVRABzQNcq10QVVvWBnTG
	 Dy5+jWnTjd4OmXUb6HLnW41Vc5UOkWd8SIGIul10cBu4QwDr8/Jz96KZcEmhVPGIfWtso
	 p1Fw8KmQ8SJArsVG3cnp8hy78valKE2+W7s64ocHGd29rtFQEIuNSXVTQJ2WtaTbGo//8
	 SMfuGXhJyS2Q+XpMM0VHgtidoacTNakudlMz1mNr6ideskctsM+cJWBbrC/OvbzjAGtCV
	 CjTixQmrqrRzzWEwyP0UVV61vWacNV28s4XmLVcqBXKogycuYjTZO4KaljqiXAD8gsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HBPZSPcZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bag1aLLh;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F3B531F0092B
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 06:48:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HBPZSPcZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bag1aLLh
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org F3B531F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA39L8C2019508
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 06:48:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=qkvWve83iFIRoFnNH5sfc9DHK+cpKGg+8+T
	s1wSEPj8=; b=HBPZSPcZaTHCvaksX7K9jbZQv9lo2e9w/nB0oqY25AexfGi7DC+
	++YaoTi1TEXO8SY+fYA7NAho4o9Y7pg4RfIkwlecaCEj6sngB0vBZzzXFiJc99Qt
	uI6rMIKDQNc6/LwSL4Mfr38SdxMqH+9VkyDeMygbCvfxvq2bLSLiJ6+W13R7Cvu7
	uezxJVcdNJLHRSzEdFV8Qb40+BEZ810GSZuMDnWW4dVjSGMoEalzzsPNFcGUOzq9
	c4YgNBTnQbYJNCAmSwJFvejn68LtOppxwcDmCN28ERCkeotCCqZqdqx1U26FvDnx
	5WrNdaawMMGHoRnWeDgSuN2b5EQIegj0r6Q==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pnbr3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 06:48:30 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f81059so1899527c88.1
        for <linux-firmware@kernel.org>; Wed, 09 Dec 2026 22:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796885309; x=1797490109; darn=kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qkvWve83iFIRoFnNH5sfc9DHK+cpKGg+8+Ts1wSEPj8=;
        b=Bag1aLLhMa1KLUIZxfZfJtfWA+1yTcB2oi+wp6JqM0d7pLoK8WUPEwSsBfBCtjuUt6
         JCPBRMXI7VzdTCE57VNSkxZXId13mWXrscZddoTuigFxtX+Jt9A+5Zz1xLxNwSsXy/wq
         4kNpUg1cpeOmkT1OiF7Tkf4sG4fOx7EWWH7EAWTsX4Nr2g54M5iKyKVVvXSsztemutpI
         dV5RigUW3B4BaIg2fk1yCteFVosAt06HZ0km2zoIZLEMSo9r04/AFUAC0m6FyRM2MgcF
         mG7b0BMY8T6dnRFI0OLl0IYpCRHeDL7qp+CkczJNfWsfMjCCZoO2dDsTfrHxC3loGusA
         F1JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885309; x=1797490109;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qkvWve83iFIRoFnNH5sfc9DHK+cpKGg+8+Ts1wSEPj8=;
        b=SzjNXycEdh9GGuIm7Y7/1Z/lDXIcI31+xUO2ue1EIh6ebdH4Dj/eoQ8M7pvEdSDf7b
         n0gtRXBAR5IRgLGBmIJPx7R1SwKRKCihnEsIcjmlfHe/qDnCQx94kbk3zhFyrrMPtpTX
         vsvtBrLRzod159ybJkmxHhfP5PS2Waesam/7f9RJzJUda7eKGHW3J/GyhJwi5PIolvTf
         S9LZGO1aN1ZLbFPRz6Eo+gsdgfHJwZIyIIe06W3JS1tqiz7FssWqBj1gyZrQT98A3iis
         xEZWd8ApkxGjTI+YRnq5rE0OcdqlkU1DOJ80dZL0SELvCFiLk7rCNaUkwM/NRKIVskxB
         GCXQ==
X-Gm-Message-State: APuU4Z+auqC6TamBxta2K4b6EF4ivdxAzMvLAKwfmAwq/pqI3/pL0m/W
	9u1luleA2UyGEPx09LFIpgKCws/2/KPSvJK87OF+bl3+UrJPf2wqfD7JjpuGNmztwrufkBBXclL
	VjZfoKp55KPFTYGrmRU1UTAj+i9eVhJz+9WRJZxiIHaBDqL21dLekYiyIRvRlNDINOUu6Xvg=
X-Gm-Gg: AZFdTZeRZgp+t8i6U5+OvcrAXHo4dgid1NkBC3AWDfkJSBcYy+pFphGdjpl6XUUJ/ou
	EDoWrTRhs/poItwNkNQLtQBRex9g2BUJ/5ADvHrobBmdmiM5VGuIqV5GJ3+WjpN60iMyyXc5vTg
	0F6Hh6vjVwdcRfGOCfthxdUmeaR+coaRCoQmYwftuKzl9mIqaLPNh2IbayHh05Trbv+n9PQut8o
	X33t9qenGhxMWAq4bKd2nyWuM4fUc9u857CT+z2CTRsWU1k6BXWfi+uX9vJwPRZOpoujsdbWXWJ
	DH8Cep0FPIexU7Q3agGCtBW4MpdYMdwIjEs1/gIqCfXOIdUOk1K+dTsQyOQrDVs/b5yuObRibUF
	CUgmkqsIFO/zvyNtjljrLH2swY4UaxHxolx3DeJHfk8tBAAjdB97NTj3xAEKDLSA7bgGqxGd9uD
	ZJBEKiXlDY9sYi67r6/btmostL+FNPSrdL6nJ+PvAtx4b0G9/LDoj6oqk=
X-Received: by 2002:a05:701a:cccd:10b0:1b5:39fb:c684 with SMTP id a92af1059eb24-1b5fe88c78fmr3952562c88.37.1796885308921;
        Wed, 09 Dec 2026 22:48:28 -0800 (PST)
X-Received: by 2002:a05:701a:cccd:10b0:1b5:39fb:c684 with SMTP id a92af1059eb24-1b5fe88c78fmr3952539c88.37.1796885308348;
        Wed, 09 Dec 2026 22:48:28 -0800 (PST)
Received: from craign2-mac.qualcomm.com (115-186-230-35.ip4.superloop.au. [115.186.230.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe684a79sm14070950c88.9.2026.12.09.22.48.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 22:48:27 -0800 (PST)
From: Craig Northway <craig.northway@oss.qualcomm.com>
To: linux-firmware@kernel.org
Cc: Craig Northway <craig.northway@oss.qualcomm.com>,
        Nageswara Rao Bobba <nbobba@qti.qualcomm.com>
Subject: [PATCH 0/1] qcom: relicense selected firmware under LICENSE.qcom-3
Date: Thu, 10 Dec 2026 16:48:06 +1000
Message-ID: <20261210064809.74565-1-craig.northway@oss.qualcomm.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: anaxHgzF5QSSivlJhEt2Zp366OlVo4Lc
X-Proofpoint-ORIG-GUID: anaxHgzF5QSSivlJhEt2Zp366OlVo4Lc
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b1a4b3e cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=vA0DZ1iWZmrIdGNIs4rG7w==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=aJaOWVakEHYhsDDvTkoA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfX0qKQlHbZqlZ1
 KIt0X6gFLmvS4JQu4ilLZstSvQv3r88YDMrUmxQhKh1U0urCrICTRz25Pd2YCTbMiryd/wA3UA0
 PKlBzU+axK/4nToDkZs3EfSCOzRb3+g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfX0KjOGrhmbsKf
 XFzE0G3T8FkQge1O9/DM2u+aycqVnl7zSe8Mv/IV5TWSZoYjzjgQlIrea+LDnOfopatfI1646pL
 9JHpk/PtVdi1d5h2GCFCNEoInzpJlsHYTiH8g600GKU+XCvSbQwIkv8SSnH5mau+ScPdst/AJ2S
 qiKfxb6ZWZz7td4nUn236c4hJpRKd9Ya9cw4aiTeDPJgiWzLnX4GUjns4EkV0iPE6IbTBwW6bsu
 SWA9Up+kaax1JCXgQge8+hH5BYS9aETngbBFCwNgBcMmrppxeVvLIIHJFLqtWls7yYcdegc3ylP
 Ys3U4/RF8hg3hwrAG5UXnRWp/8clNqIKb2sFa6PUDRvo69AXgPlimq7FWYQwrUXFLzA+l/E5DTs
 WyAxYD0pM2/zqjzZPdWLr01VS/TNoaGp/a2GcYDHfLfGM9bBBt4fSszr3zY79ZSizjjbywKMvKJ
 WP69svmLtwonjJPitdA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1011 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100026
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

We are updating the license applicable to the Qualcomm firmware covered by
this patch. Qualcomm Technologies, Inc. has authorized this change. The patch
adds LICENSE.qcom-3 and applies the updated license terms to the identified
firmware files through WHENCE.

No firmware payload binaries are modified. Copies distributed under the former
licenses remain subject to, and may continue to be distributed under, those
terms.

Validation: make check passed.

The selected scope covers qcs6490, qcs615, qcs8300, sa8775p, glymur, hawi,
kaanapali, eliza, x1e80100, shikra, and nord, plus selected shared Adreno,
Venus, Iris/VPU, USB4 router, QCM6490 DSP/QUP, and QCA6698 Bluetooth firmware.
It updates 194 manifest entries: 128 File, 43 RawFile, and 23 Link entries.

Mixed WHENCE sections are split only where required, so firmware outside the
selected scope retains its existing license. Link entries transition only when
both the link and its resolved target are selected.

We are submitting this initial update before applying the change more broadly
across eligible Qualcomm firmware in the future. If there are questions
or concerns about the updated license or its application to these files,
please let us know.

Thanks,
Craig Northway <craig.northway@oss.qualcomm.com>

Craig Northway (1):
  qcom: relicense selected firmware under LICENSE.qcom-3

 LICENSES/LICENSE.qcom-3 |  36 ++++++++++
 WHENCE                  | 148 ++++++++++++++++++++++++----------------
 2 files changed, 127 insertions(+), 57 deletions(-)
 create mode 100644 LICENSES/LICENSE.qcom-3

-- 
2.50.1 (Apple Git-155)
