Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F37606A31E
	for <linux-firmware@archiver.kernel.org>; Tue, 24 Nov 2026 12:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2P8NLrs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hJXzxa/8
Received: by smtp.kernel.org (Postfix)
	id B09061F000D1; Tue, 24 Nov 2026 12:43:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795524223;
	b=Nv2SBFo7sUkbTzAzqNCv/p/AcefCh/dYeit2YXvRbk3nCPdKxMzo/Ut77YzONXpsWQP+
	 NEgnmalxcvi+DJ43s1v/v4bN5JsF4opi1wvJHGYWdUGivzwpiF9A+wow5koYnRM6CrxXN
	 1IFOlWuCheer4tiY3e2OU1ElNYLtiSVzJvFgey+Zq9y8l2lQQyPOU9a48YA6sICFxtI0Z
	 a4QzxA8LbqzZT3TdvrSX1/I5I8UX9Nwa4wFbTxoa8YPaf+J0wXedtK/jsXeKHlF7s20wQ
	 pCyUn8NW7pIpH0J9+IB5SI0kOT2sMNpDK0JKOpqytPBt2+6ckdNXJFcpMkpbrCO+Pjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795524223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yZD/SsOtYzPoE/3QUCFcHnyNTAa2tvkhmZPJkdV3O2w=;
	b=sMYuGtIXkNnCiXPSsNBR5SfJEOq6XtKeFxgU606qXAbkyqgyjqUNgvtrRIrITo3WtPc0
	 Zsli/eUn+6hHZmRW9T9ARwVXh12geCJe/7zYRciVpvPl7Asx/rGooOx2hkq5P/KrQP0BE
	 +pSxx8LHWgikvLRzUKUCz2K2+aseAT51oiiztH/kYrR4A7hbmQJm5OoYlZltj7HCDkJCQ
	 6V9ZSo7f7nC+lls3BrObpJSPtDdQHiqmih8wx/k87rmAIMtwyzQ4OGbhDbyhXB9lrUMR6
	 j7zcR0GqULGLpN8t9N3rfRHn91RH7LjQS7t5AZrCC9YBNroA5Uvml0yiOR7pMVDYkyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2P8NLrs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hJXzxa/8";
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B9C8C1F000C6
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 12:43:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2P8NLrs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hJXzxa/8
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B9C8C1F000C6
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AOAutea749674
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 12:43:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yZD/SsOtYzPoE/3QUCFcHn
	yNTAa2tvkhmZPJkdV3O2w=; b=A2P8NLrsOx/ZuN+C60udwT2s2lhCogGJYUIxe5
	1ZAXcW1is+ynvhp36VIz02VZzgdA+JH8CHuJ9i6IwjwddO4k/w1WpjL+SLWNTqi5
	b/2U43M5swGSFY9ElSNAxcGQnXLs2enVckxfg8ckgVlcyQUOSrqDjgEGO5V95SXe
	3EtupWBBm40VM8i1OvXcECFBvPjwf2V5X7zskg4aY22HPsQ764hr5Fy4D/Dywu5+
	DnxIhEnoxZF5D71soBkAMsyeIYTY15V1qWuyiuARlYIBACJ8EefbHYKbEqFhG8Fo
	Xhh0TyhGXmj7rlsRTVQs1v0LAXM6g+FSLWAh61K7qwMgM2gw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j4yvb2r34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 12:43:37 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bb1a7b0e52so2990142b3a.1
        for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 04:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795524217; x=1796129017; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yZD/SsOtYzPoE/3QUCFcHnyNTAa2tvkhmZPJkdV3O2w=;
        b=hJXzxa/8c2y1QA0bSFTp/wxFPqjvMld7i/cNi1lYyrlAGKfllQI6xgTe1prHfDLDaJ
         xe37VmhFcSN1JHzpDmH7WCz56Ov0InK198wr4fMhDgfNT2n1SUmkPKkX0eXd50Bhg65w
         j73CUR8RK/wcoQIRWTXP2Dy1O31ZYf/Q3YqlKQNSHqF4gdVbUUCtchCYyTxiXjad1yJr
         YnsGbSIiQ0UFWnampMRtVrU90vDB0MSo4xq43TUgm4I0WMXjVDkkHBLOTImytD/NzVbl
         WIEEcV8fu17L4GNe/BDwXNHo76Kkz3nwuRhgEc29l7TBy4jCMBx8tWTGHyn9XJZtAcPC
         ym0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795524217; x=1796129017;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZD/SsOtYzPoE/3QUCFcHnyNTAa2tvkhmZPJkdV3O2w=;
        b=WasArTNQeKo2a6O2JCVhhFRWA9cCkaHNCXaeszBMVUeAST/3jq2NXH0TIz/U+S2G4X
         peMdheSVzHF23BtNzb5U0M85l6+Fi0uVBSj1W6iNxFeNrK5DaXD1qlQ3hd+uCyc1rPst
         V11T8mlV6MZSHmRK0+59kQ7ONArJ3vcCRjwS139mkY1hwk+LSuN8SvVZc1HZDESWKX89
         KJZrDorW3WbPMEsvzeVTp0n/mrYbdyg3MvUtrZMvb+WJ1cMHFDFqz3GJxUZEdEZ7yaf4
         4eULguPZfIdp4rWdBjV4/3dH/XPq1yqTgITfkLdyqTu/LHLPIeIT17SjtN8ut0dnzK8A
         CmAQ==
X-Forwarded-Encrypted: i=1; AL+hErFm7vyZvd2w8932cMuU696aX92ZkoiFIFQ9xIkkD8OwXSli5YUhamM+/hVk+apZgOpuVqTzDAfMiPew5IZv/Q==@kernel.org
X-Gm-Message-State: APuU4Z+W1xhnwzmLwYyAoOL3UDv1JiyYcvVD7ve8J5hsX5r+i+u9I2Ce
	Yk3NAyqmlrb58NKoe0PiZ5z7an6hH1vKe3JjGxIL8EsdzdvYevpN8BOrJOiwU9a/tAvNFZI9R/H
	OEiqF5IKLOHT8x3xTkIIcNpwBOIzhkLGZdO7gqCxYcgrJ/f7GRE79zGbYBFbggA83bXaXhzM=
X-Gm-Gg: AZFdTZceC7rqo072OoHIlRUO+APHYeIbAAZcULKXw8GROWmnLXtwcpu/mp+xKZsXver
	4f0/YGJxOD3k9DCBaBjNHx99yM/BV8FgsmYglNd5BgJClcU2v4fQBtDEJJdwiQoBU9qPfLSWIqJ
	63eVt0xuZ3uM8zn13oRSRMZuCsRIbSG35rn4R9HTKlwq/v+qyhsjU5Jd3n4d0c1cTgj9WUp43QD
	5nLmpEv5Joc2wINiHO5RnWKzKz//DG+WL9QgURhvVUDGGFe+9ExN8aX8ir8GTI2kUerp7pmSzLB
	aF9f//EKnEcwANyVxo4vgNXGROExJgxtjOUwo6k20TZaNsZmCzebLnsq6CY1vGMnUpLpFBUfYO4
	ZYCgUK9/oL/rHilcG7Gn/px5arH3Nf0mVC02pS8ZFu0pcaTlo7tSzvTqGUs3tGbCWG7+F2D21I9
	5dtQ==
X-Received: by 2002:a05:6a00:32cb:b0:848:77b3:579a with SMTP id d2e1a72fcca58-8c87b8da4f3mr12920308b3a.17.1795524216587;
        Tue, 24 Nov 2026 04:43:36 -0800 (PST)
X-Received: by 2002:a05:6a00:32cb:b0:848:77b3:579a with SMTP id d2e1a72fcca58-8c87b8da4f3mr12920297b3a.17.1795524216081;
        Tue, 24 Nov 2026 04:43:36 -0800 (PST)
Received: from [10.219.56.31] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm7160790b3a.3.2026.11.24.04.43.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 24 Nov 2026 04:43:35 -0800 (PST)
Message-ID: <9e1ae31b-73c5-43c6-b7c9-d242c050eef8@oss.qualcomm.com>
Date: Tue, 24 Nov 2026 18:13:33 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-firmware@kernel.org
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
Subject: qcom: update ADSP1 firmware for nord platform
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=aJ1lOr9m c=1 sm=1 tr=0 ts=6b058679 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=qC_FGOx9AAAA:8 a=UXI4rCcyJQlTlTAdzDEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-ORIG-GUID: 6nhZiFT9Byn2mkdlw4ll0IelhlJN4SpY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI0MDA0OSBTYWx0ZWRfX08yWm4ux6caJ
 VRgYIKfpHir109rlNeIHyRNVOfT0N60g4xBiiWwDW4fluCBF7bLBZ6orLquHR/ri25W99LSpM3g
 l30Qd5iZlkJ9IZ/+7vUaI88QGuqcOK4=
X-Proofpoint-GUID: 6nhZiFT9Byn2mkdlw4ll0IelhlJN4SpY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI0MDA0OSBTYWx0ZWRfX5uZIF8L5I7bC
 XuBf1ecbCs3d8WCtQ41e47eBO9quYaFvL8Fdg64CP2T36LLSPDj8cBcjXLdeDIEqcBR5sOPYMpn
 5WxALzWSrmm+Qe5tG2Fn5UUzBPQNcowAw1NqNk/67mYsN+DXtj4tAWT0t4Gmm/iMhHnH9el50vH
 sRy0WXSzNUPTPKuQse/SB8heeK2+JqCv0KGLdwthd+NFL23LUiRsYF+sa1k10y2tOAgXjO5x5iT
 jVdKFlm2OCp4w0mofHVBX20rxePeNivNk5aQmDfb6BhRvyheK1t0244jeyOZSz2vNKVrErW6/BQ
 YM79oPsYOVbI/wcJuO9DdyrOBNBfIClha5hfDBZCsoplfrSbM+BUStgi78vpxhtcEF1VKvgrl0O
 FMFKH7oFTFBSXtloe6WCSJng1XjWVXculBvt4s2r2E1JUagu87ARDiPXdVdfKNgTVaDk72yp3iv
 rnjsSyiMhK6Eags+oIg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-24_02,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 priorityscore=1501 malwarescore=0
 adultscore=0 bulkscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611240049
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 9a364ea424155016663bfddcb37a64af4a1fb927:

   Merge branch 'clo/dsp-fw-shikracdsp' into 'main' (2026-11-23 17:35:10 
+0000)

are available in the Git repository at:

   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git 
dsp-fw-nordadsp132crm

for you to fetch changes up to ff57e126410d68ec1ec107f3fc14dc361184973c:

   qcom: update ADSP1 firmware for nord platform (2026-11-24 18:08:26 +0530)

----------------------------------------------------------------
Saddam Patan (1):
       qcom: update ADSP1 firmware for nord platform

  qcom/nord/adsp1.mbn     | Bin 3470272 -> 3486656 bytes
  qcom/nord/adsp1_dtb.mbn | Bin 73728 -> 73728 bytes
  2 files changed, 0 insertions(+), 0 deletions(-)

