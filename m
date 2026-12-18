Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B2D606A31D
	for <linux-firmware@archiver.kernel.org>; Fri, 18 Dec 2026 04:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMNJ5Ft6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e7Zmkavf
Received: by smtp.kernel.org (Postfix)
	id 593981F000DA; Fri, 18 Dec 2026 04:10:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797567021;
	b=eYnF3GHUy2NQPHg/bt8xNSp2KcfkJsWEef550XXxrO5UkJ9V2QjoDHRTuFkT849KBAR7
	 GxGk81xFyuzCJETbrnKIFirWNUh5mWHeOCr/h5jEPmTwWdrLTEUm/rPY3Qgsn2zTl2gPC
	 hHwXC9UAGd0Q+7XWlZFiwpVG42SA49umEcS6PsFdqOJdryILaNp/qDU9C4Om97513kMqT
	 rOU/QYKC+vQ27h+CjG5zps1Qmxneju/1aZRo5Nu1Ua/qMb9mDIaKnluaU/e42EZR3sHF6
	 DPejF1BUZXwnh8SUtdgwWD/47sLlGGB/x9r6adLnsZLR2zIio0yFqMeDR7NuAyuWDSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797567021;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cNDRSWJcMgfxsZCn2dgLcGeeKQWPtMvyFHegyrQkc1U=;
	b=jhnxz0sJoIWFA3sDdLfvgtX42xmIV15u7hcKpIr2BfvIY0ww4zrIKnosUkapjlSMIbpb
	 Fijh5SlneDdIk3BH7vzwvrVWYiRNSsi7mYmD4TGMcTy63AzHJlMDV0uK6lnc1SGJi5BWd
	 AXQTkYUlCcCao/msieM9xmfLk6VCjt+BzBwFj9ttncg61neua424phP5eIp8jsRZURC3c
	 G9iJqo4yA36FJEMOw/pSwJdjqmJIQ6gL84stHBNavzniqOG/3xOgyGFw/XXvQjwAi4r4s
	 zjM/WR4p2tpSjtfzJUzL7IysAPSzL9n92iL4UlWJXouDlXkft0m/PPpRCwB+M+E+06Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMNJ5Ft6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e7Zmkavf;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B6DBB1F000D9
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 04:10:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMNJ5Ft6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e7Zmkavf
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B6DBB1F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A2oF3608283
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 04:10:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=cNDRSWJcMgf
	xsZCn2dgLcGeeKQWPtMvyFHegyrQkc1U=; b=BMNJ5Ft654kUX4Sgk5pCihQbuX+
	duKLaMqeXRoNst6Ya0FMlFzgMTMMo0OC077tvN/CqJeyw9/J7PDU0n1Eih9ZeTmI
	/qpIAEmNa8fnjG9jfgymGIA2BSYhA9T4+bJ3HGPltg2r3Zy+wGjEc3UpPkhR5PyN
	EUt1imA2u04ZK85bWo5hOYcowVejum7gxXycj4a7LXacZAbjEPyTURftdvk9hIGs
	UByV5uCXOVGVe8sXB5a18EGAGiwm54CjQC82XqLnaEO+CnKHwDX1m7z1d8126kCw
	4hgN+AsjZ7qGjqHDlxwK8UtR4mc4KGS67lxBuyDCFsEUz+HPaYynwgere8w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp801r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 04:10:19 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so1802642eec.1
        for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 20:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797567019; x=1798171819; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cNDRSWJcMgfxsZCn2dgLcGeeKQWPtMvyFHegyrQkc1U=;
        b=e7ZmkavfxUTNxiDzU8CgzIxe7OGpugJjCl5ByceZfAjbKr9o7YrvvX+3c4KlvrI87U
         IJX5WDLqJj12rqnhMgyY6kmhmChAQ9aOwmWguh96Cuqlt6BBJ/mvKfPq8EKaP7Y3uIoK
         CgUtRyG2SxFDMGDlFAmRoSMUzBHJ6H/OB93HmtsHocZDtUQbqAhzMEMeHiOPoi9lDapO
         VWsCkVVsi2KSLfAZs2o7jdalk4fdl8aZPOmwcLqmf4tZsVpJorQKqhF2IE6/KVTRH77g
         M6qIwgyosFG9xoy0enT7U38NI60geOIANfrx9TRaPA6DVNMEV4OCs9PpO9TRxaTFDQl5
         hk2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567019; x=1798171819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cNDRSWJcMgfxsZCn2dgLcGeeKQWPtMvyFHegyrQkc1U=;
        b=jPWM5Q08RmU6hV6N3sXSEPOA/kVBfqTxLR7O9DzExkwMzwB/o55sC/n8s6+hoa1bVw
         lUY/pLEdgUASMJa7IE7RXq1XVOK82pOwWSoVk74gi5T/dIwCIQz06B2LcrYLhM8M6fV2
         YA5azxhzFtHS3Mmyr3JDJiM+Y9Prbds6JznYsRiaSJr0QQtX2XgLouGtaT489Zzs24Tz
         efXFaaMW3o4G6bkvBY/u1Y1FgLgEK08bESceeJc3KV37vZufQeRNDpL3GE32lLHX+Mdp
         e4Q+1FZ1YJgqZXeox1Hx9bvUYAoKsySIWqoOlTQf0VtrEzHzsB25v+NbRO21b1TvdPx1
         ZUGw==
X-Gm-Message-State: AB4q+uGhWU0SqAX9RX/1kTAEr0ifEzFo4AOur0gyb3Vigw9UqG2cHGCy
	ZLtS+UQin7gyzQeA2ubaUPWVSuDMUz7vS/wj0X0lQPmVRYJwHLDkfDZZVG8T89nKw/TnuDXfbax
	4Y5maRO5YAgAb/6gezq638X319JirPVWlUdHPwyyq0jX+1KZ8qkI1t6DikMauUF+mW/Hx7eYXhg
	==
X-Gm-Gg: AZFdTZeS+ZwbJ0LVu3yMcHpkiNTYZXqMqg12Ml2hbplNbusPoMc26r8rQbg50dWfr+u
	lWzT2LxRD1LUF0FJT8dIyGDF1C73+FPRMLYfgqMhIZtgh/2MxP3UYBNYKdWfUSqUrgFaEr6Haki
	CmfWxSJStnBG65jHTpNlJG93EwCxXaIDDJ+hifLirg8CBe/YfCdN8gvymwBCw+kmg8v02Temacy
	UF65DOkN7xdvZyg3+91r5cZdv7PBPtmGI8lEALp8lCm11ZoqZHopQKZhWB18ZxZsaUUCEQnnayA
	mz2l7S4S4uADtCenEGTrDOzVFMRr30pWO8sGomLrKJGCinL3G6WSA/L4+X3LOPdCpl8UCsOq0GA
	d7Xfm5bBBeCkhIKTQKec9GuTU1kUJ1B+66LihdCpzv10DOg/tExw4DIQCE+mVQth069rxMVg2mk
	tzomnVqPVBvgAnxUUv3P4LOitGsBqH5E0Mr8UXHaUnODvhInr6tQhUY3auAFmPAhNxrD+VTzY0o
	pYGAKYYhBkk6pBsEYk29ES3GQ==
X-Received: by 2002:a05:7300:324d:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a8496dc1fmr1212092eec.0.1797567019030;
        Thu, 17 Dec 2026 20:10:19 -0800 (PST)
X-Received: by 2002:a05:7300:324d:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a8496dc1fmr1212066eec.0.1797567018340;
        Thu, 17 Dec 2026 20:10:18 -0800 (PST)
Received: from craign2-mac.qualcomm.com (2wwdjfg1zthr1x8sm99l.ipv6.originbroadband.com.au. [2401:d006:cb06:da00:bcee:2b04:4927:64c7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm20037413eec.2.2026.12.17.20.10.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 20:10:18 -0800 (PST)
From: Craig Northway <craig.northway@oss.qualcomm.com>
To: linux-firmware@kernel.org
Cc: craig.northway@oss.qualcomm.com, nbobba@qti.qualcomm.com
Subject: [PATCH v2 1/1] qcom: Relicense Maili firmware under LICENSE.qcom-3
Date: Fri, 18 Dec 2026 14:10:00 +1000
Message-ID: <20261218041000.79241-2-craig.northway@oss.qualcomm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218041000.79241-1-craig.northway@oss.qualcomm.com>
References: <20261218034530.38799-1-craig.northway@oss.qualcomm.com>
 <20261218041000.79241-1-craig.northway@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfX5C9QWEDbzLcp
 ROWE8FuqcYrSUDyH0VT5i8Qd++O77EwnDNAK6ZswPweUGEqPwzDXBDLBmY4594v2P+A24ylXouV
 BSz35wZrzXN5rrERq87a0ujXIUYOML4=
X-Proofpoint-GUID: xzs4CNo0lwASt4MVSNFLwPrX1vSJLbTw
X-Proofpoint-ORIG-GUID: xzs4CNo0lwASt4MVSNFLwPrX1vSJLbTw
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24b22b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=aiuF2BVn6xH5GsDJOi8A:9
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfX5SuDDGvlw1dY
 3Gd7nJcyuUO+VS0r7QeX91dGVtzeyB9V5y9oX/P7Yd0jBrEvE7Zhfar/SzzU8XNfQ5nVcr0glr8
 EmNM6trc4jdBPANvF5k5a1+X9JDCvcSJm2QrsxCada06Hsj29ZkAp9lK7SQyMmzSZPhuT37zrOe
 GkBPXqQlj0S5PSs1sVn/unxXjxggqhtEidWxqt6LyRuPbm8Wr3W7f+eGGZ8lsnRf/RF5wb3oPGy
 2OUeaI7Au0rqfXlbeLtOWefP7MMNxjygEP3J18TaLug5xGnqeLWuoN2UTV1QD/f6M4p8XjNk2vC
 ynX4f5/Ig4jQojN4om87WE4d3JcHUA+O07UJlkt8R+a80Y9U1L1QK5S2tMZZFSXDqaqY5cNxlxH
 QhphzA2/KHP+urF16mUYN9dXB15T3goX5+9auYFE+bIUDM/+8HBko+eFaG0Bc7DWjcR2YWYinWi
 bjdJZVZQiA7PUXvglZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180016
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Relicense the two Maili ADSP firmware files under the new
LICENSE.qcom-3 terms. No firmware payload is modified.

Validation:
make check passed.

Signed-off-by: Craig Northway <craig.northway@oss.qualcomm.com>
---
 WHENCE | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/WHENCE b/WHENCE
index 19272bc0..89d9746c 100644
--- a/WHENCE
+++ b/WHENCE
@@ -7680,8 +7680,8 @@ File: qcom/maili/adsp.mbn
 File: qcom/maili/adsp_dtb.mbn
 Version: LPAIDSP.HT.1.6-00962.8-HAWI-1
 
-Licence: Redistributable. See LICENSE.qcom-2 and NOTICE.qcom for details
-SPDX-License-Identifier: LicenseRef-LICENSE.qcom-2
+Licence: Redistributable. See LICENSE.qcom-3 and NOTICE.qcom for details
+SPDX-License-Identifier: LicenseRef-LICENSE.qcom-3
 
 # qcom/qcs8300
 Link: qcom/qcs8300/adsp.mbn -> ../sa8775p/adsp.mbn
-- 
2.50.1 (Apple Git-155)

