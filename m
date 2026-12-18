Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A480D606A31D
	for <linux-firmware@archiver.kernel.org>; Fri, 18 Dec 2026 03:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDLSOEn/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iR3q8CZP
Received: by smtp.kernel.org (Postfix)
	id 96E2A1F000DA; Fri, 18 Dec 2026 03:45:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797565547;
	b=1Qck6zfjVH9FF+Ix94DsXHLMBsp9i0a+3hmO/66wminP2iDykUZy8gA2ZnxYh0/ICE1T
	 92ZcvjGjjGai9T85OXSvXHRzM4ntbTt3AUc7u2a273IfmVDKzGt547gWXBXg1AiYhyJsn
	 sThAZbUamIOjXiOwxvUZqxqc4qcELYk0RVW9rjBs6EObUH0vgmGA7AduZgTapGAeBE5CE
	 1RmmAnqATXRs8Sl/wJwZlWddJ8DSHR7TqtoCikh0Eak4Do4XFfjj95XQIoI4U7c5Cw+/L
	 OLpjdGogo1WfU569ufZ26rr070JKopGOXH/MxBMp9nMYol0mkIz1sXm+CBoVHlRE6iA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797565547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qJNmsCHa+K2izZg+fDtIxOAml+fmPXvRuvZbrwZ4Oac=;
	b=mlbG5rsrgcHRS3Xwl0whm224TVHrQsMSASM3uiSuZgGmwkX8h+k2nyIpVFBMHHmeqe9/
	 heStqfS7zAhx/gprIu2AEB6uuGcuMClmpWhzfHsQmO1b8cgMcfsYtjlcfJF2uIr+xHuwV
	 XjjG36EfqRGRiknQMKqb5ggZ95M8n4VJt04TS/7JGdKVviR1+bMsjI1eRnQijeA7Bouf5
	 UZvgQGgq6WuRkgW1QMQCwdW2dVicoLNHpMqrHHxI8aq5WV+rlFbmRnfQrPUhRf03duLQT
	 l6R0DU7Ya0efoLKQtnfGvwC/ggxwUun3IlxbhMfZ3+ymgg/C79yWwGG59T1ylmwgJjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="kDLSOEn/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iR3q8CZP;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC4831F000D9
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 03:45:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDLSOEn/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iR3q8CZP
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org EC4831F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bGSa1313333
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 03:45:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qJNmsCHa+K2
	izZg+fDtIxOAml+fmPXvRuvZbrwZ4Oac=; b=kDLSOEn/BpMd40zZDPTsui1gevd
	NLJ9s2fCY4v7rOexgmQn6yV6aSwbKgxpZmrg6rEycoeb54RdRrZkKkhBYfaUUEc7
	QVeh+CD3+WgIijBYiJ6sbB3C2qiRu586X1qvbGl3lwqgXi05OHXvVlIHm1WkJQXL
	SOQ6XqwoiYyEbWkVwZVoPyUBCO57Hd/F4AK1YshnE5AICkEXZ3DJ2eag3du9c1o1
	4yzuaA4sQgBBvQBPZRQ5vmI+CDPBq+aNCyBofoGak6vA+XRYWbVLegLGdiTkvikA
	IBvj44/+ZwrGw5mIQtICfQWmFCw1LsEDunnGBrenyrXJQO/3jdFdPHSUI/w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6axx1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 03:45:45 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a489564e1so1644869eec.0
        for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 19:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797565545; x=1798170345; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJNmsCHa+K2izZg+fDtIxOAml+fmPXvRuvZbrwZ4Oac=;
        b=iR3q8CZPDlGBTSZEzI39MRrzvatee/GA0oIoHl59iw/uBkKisd+qRF6XN8vPIC75yr
         Fm45jvirbj3/Da3EPkbgYXqHPoXmkyCY47IWz+Bzxa+klg4452eMsDiOcjqrnK0mbqU7
         cDSvmtEyjPz+cBZA46uf6MgpMaTYQP5ZpmSttrGNehPJaNRHp2IuMxwxYuH4LveyqapK
         +OFwUoqEw3I+eQ3OIEqd75Au2Z0VHVOVxyLJlLXlvJXuzCci3KqnfskKS75jblGax+Q6
         ehSkIJGUIkJt1pa/d0rjiOl1RhXe/f6wuoJ5K2PK5VePihADllZxVQ+7+5JLe/wCuA9B
         Y4cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565545; x=1798170345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qJNmsCHa+K2izZg+fDtIxOAml+fmPXvRuvZbrwZ4Oac=;
        b=PpdKrfLP3fQy/T9PegmRDv26bHjMdBFnLDWb6ln8BoOYOVhS3gTggCa+TlHpDlt9l5
         I68PSHP80KVOAlT69XfZy04fQcgr6HXuAethrgwA1KGTvwZF5jviHXV6d4YxRYArj6zX
         VJJI2uH7+IJ9pm4F8XOFyKL4Kq1HGUt+8UFj6SPFjq4nc/lS4M9cNvF1vNBB9Z3t9JLH
         MyNgZciJQHW0Mr3kwnFhYgNROZorCJf1qLj0lYpKCzlHsSmk7AwMeBvHBVQY0Sm7bPTQ
         kNh4VKLBkBQbmRbEpEbxmQ/GdP1bexrQP/HcB7MsXA0Yjz/IJEkl3oMolddVThFEJXWA
         RLAw==
X-Gm-Message-State: AB4q+uFXS/o67VGAKeqkxPO8WjpgbzjC1CJiUu56g+3gN/PnpCtADymB
	BuHTnxbX8KgRdsU3RlVgCpaoSasnaqpfpJ9J7zrWwli/RDGQOi6ZEZPqaZAXRInW/hKXzeBKJ7J
	JeJzodoDUwkz62nE8ZEhh3VPuYvetZ4zsm4BPY5vLNPAUmk/NQREnU3x970RQBo9hkjz1ddD+UA
	==
X-Gm-Gg: AZFdTZexxj5HE5pllrsPKGoWh1GEdwpU5qDKbqVSR2zsJZBkWDivfaVO7zspm1fzgtP
	H6SzyTdJGj7r26Zoq3AQ8lCrfWuTBB33cMYKEGvOg2UxrAun106e2Nbd5ak/LQzmAgadMFnSTRQ
	sv1ebePo9p+GhMgBv8VclRoUPTqACORibbhcZJ6NKpPkQk8bqJwGu9AfjvydYCZ49TpKStCvVo9
	SKJWtA2pqrv7bPCzdC2pwIOk3NnFoc8YSGuFICzyONW2g463qcevHPGkaAolwt8LWIqr6z/weql
	6hquFPqGCCPhIXIU/QJAxv7AnP5MSIQMkFGt9AwPOty1nc6dx3clj4pbmnNLhP7AjUV71AagMUz
	hBEos/izjx7ha67zAcEJZjC7HIbXSAwneTqsgSS6Fgg+D5aEY+JQzfsiebXb/KgReQCmyRuSlk0
	Dt1dW0ntnrVCMiHeib7YKxlgOjirFZ8Qjl2aeF6grcY+ygizaKzQ6FYWtLsIMZ+bOTDAAEJZ7Q4
	FwDQgVq6lFAt5ua4NpE6xClrg==
X-Received: by 2002:a05:7300:7488:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-38a725df985mr5239572eec.20.1797565544705;
        Thu, 17 Dec 2026 19:45:44 -0800 (PST)
X-Received: by 2002:a05:7300:7488:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-38a725df985mr5239543eec.20.1797565543899;
        Thu, 17 Dec 2026 19:45:43 -0800 (PST)
Received: from craign2-mac.qualcomm.com (2wwdjfg1zthr1x8sm99l.ipv6.originbroadband.com.au. [2401:d006:cb06:da00:bcee:2b04:4927:64c7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a7cb3c919sm4685123eec.6.2026.12.17.19.45.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 19:45:43 -0800 (PST)
From: Craig Northway <craig.northway@oss.qualcomm.com>
To: linux-firmware@kernel.org
Cc: craig.northway@oss.qualcomm.com, nbobba@qti.qualcomm.com
Subject: [PATCH 1/1] qcom: Relicense Maili firmware under LICENSE.qcom-3
Date: Fri, 18 Dec 2026 13:45:27 +1000
Message-ID: <20261218034530.38799-2-craig.northway@oss.qualcomm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218034530.38799-1-craig.northway@oss.qualcomm.com>
References: <20261218034530.38799-1-craig.northway@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfX+E0IYE70WTpk
 bWJQca+d+kg59f13RwhzUKRPlSY37p/nLHIv+ktgM2Ctq8OTJOSDqys8wKboPnIx/iCbXQrRJwH
 NyAER6Bk6eCHvDJ0XDDX1iPIRWJNC9TxCs46SyB2+fF/GgH/I5jqEoWdAqDhMKfljQuuHrRbhYN
 oCsckhxoXy6P9X0KtrKbuYVVModPdu01X3YLorPaecdJH5Ckal/QWF38hDoEz3l/O+Fa5GDmIMn
 2ahjUebmSB34GTVxbnMQPIhFJm8EmffBHcQJeiqUYTbYsP4b2ute7E6vXZoUXhFiDsylY5NyGBp
 QM2fZzQyN4UeSS+QSEt1JX3xUMQ1Sn0T/G/wbLJmQ2h1iIAMnjlebVTzRWy+q0FExZC5RlEamEM
 jyhRRXxsGL+fLUQ8THyo8SkCvVENOtCxDjUwEzDyuQd8uuiRzqh14LoqnLqb65R+PyCwCVg+7Ge
 TAx76OUTmnCo3Ja4exA==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b24ac69 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=aiuF2BVn6xH5GsDJOi8A:9
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfX1IQ1YdV4jBEJ
 QExAuZDT1ynEb6Po5wynBVvqRYwJ99c+KItKLfkTJrlPANMAsodqwhbv0cnswnRDr7uRY8gBy9p
 52/34SP9endzWtzBased8gMcQTn5298=
X-Proofpoint-ORIG-GUID: fXBYWHnQJs0cRPvrXVojcJNVRlJr3eKw
X-Proofpoint-GUID: fXBYWHnQJs0cRPvrXVojcJNVRlJr3eKw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180014
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Relicense the Maili ADSP payloads and sidecars under the new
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

