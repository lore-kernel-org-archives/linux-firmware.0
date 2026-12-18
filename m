Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4B5606A32D
	for <linux-firmware@archiver.kernel.org>; Fri, 18 Dec 2026 03:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8jB4cVP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8jdA8zy
Received: by smtp.kernel.org (Postfix)
	id 8987F1F000DA; Fri, 18 Dec 2026 03:45:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797565544;
	b=et4yCwLwAsSqDvFrSWLbb1yHxYh4Mbt6n51NfLv4CqZQWeWG77opEnoHnArRdBWrkJR6
	 fJM4qZartQ3qROGhsq98Bev/lQ5h02NB7RS7R+dae2+avImoWd2T27PPDKDzz339Pak2I
	 e/HEyXpWmdMaE6Q9q8hMqgYc/+xon+PkdO9AFQ9YVL2/gSS04KVCxY5KoBlXLNrdWEBoM
	 /TM+uR/sllUyUHE3pL9MCn6mc7eA/bYQ5H1iiqOA/K5mZ6LyhbAxwHzOgszInB8+BLFTv
	 SbTzrsUDW+UpwIKdzAECAnVyfOdGHp6bkX+Y590Bv3PiUvCBpikD2XkdD5kYuyIfQhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797565544;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ydYM+o/inSxRMB/YhKMIAyYh+W/BKEG6R+TXCmq33uE=;
	b=vzh5qeu/VAR3NffOT5B1DYEDKrEHBYDG08mg8WxOvS1pzc00tzmpaKql2RJOEhwPkcDk
	 QgOBVHxViW6LkgOaFMBHuuYz6jKrjP6oxjbEPZL1xADlimP8O9EAUZcc6r2XHScDGq6C2
	 dYJfVk72cM2TT10rxGhBIwPU75UxEa+E3oUmL5E81XPNCEWiegDLnctsnADPMmjJ4tMG+
	 bOQhJOVgD18qSUbF3KK9ioVx7lE5s8P3EvHBMHGe7343+dCUb5ukfp07KZ9rptLZxEdfl
	 M/vuvLF10R9mhS1ICOaa0XZx8vUYrdZfn2LYvGdOke0sJikp/t4a/qyl6XlY5eZGQ0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8jB4cVP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8jdA8zy;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E97581F000D9
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 03:45:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8jB4cVP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8jdA8zy
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org E97581F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bA3t3535086
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 03:45:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ydYM+o/inSxRMB/YhKMIAyYh+W/BKEG6R+T
	XCmq33uE=; b=k8jB4cVPAfb+AMJT416/ZDN/1GvlGcNFNgIWZUEp5mf6UYCX209
	r3N5tidnn52WBgy+KpcOMQ/85Z4/z0yKFho5yKSenP3ZLTfu49/jytKUZh3CYAJ7
	kiLVGnk1yerCuWAgVqBMOCUimGbGmQqEA0TICqz+wdYsPBYPxQmX2350oWmEki73
	U05diiy9d8yL4Z9p5HUSFYRY8YAvrs7/FEoFcQpoL63rEiSKQ/HF84T24xMftvjx
	ZhlA2gYz361B2kEesTqBRR28cWnEm15aWhkoEzGIAxjYMAeiKXh1TircXdECxgLo
	glbBRtwIWNEP/XK3vovRYbC/W4Ofb3SE17g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvem6yj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 03:45:43 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386df943355so179025eec.1
        for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 19:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797565542; x=1798170342; darn=kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ydYM+o/inSxRMB/YhKMIAyYh+W/BKEG6R+TXCmq33uE=;
        b=T8jdA8zy7fTau9vFqXay90GcvXK+4z7kcGcWT3YFHY8Jvw6+RO76SBlNbgy4Jns8Nv
         j/QX/eR3kOZoNe3G1HYG4ZnAdioLCwCrIXRml8ZVo5cqZ+EoYAMv1r9NZ80TJs0Ryj9D
         Xg+yI3YhFk3xI2TJ8XuM3qjMGbZ0ES9RccxuByfvrdzB22Y5F5370f5Fbjd5M3vf4eD+
         +4ceGa84p9BGdgpzdo92UO4DsL5U0mMYIKNHmk4XT+Y+6FrV3Wyo99bSYhYp9eTi2ZEP
         d343SOHrhu8sg4FZ+o5DJkOZkMDUkizqjRumJWDblejIV0PF9EXRC0MnuJ6ZhhVYQhpm
         be8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565542; x=1798170342;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydYM+o/inSxRMB/YhKMIAyYh+W/BKEG6R+TXCmq33uE=;
        b=2JpWIAAy+MfpjTdWN8KuJsh6R4cPkgN1ca1kJriiQQL6yneD00AUlaA/CsTAX+yUo0
         xnmGBCAlO8debu894UxmmJK+ZM9zpV7gWoO2Sx+SXlQi29TMADzdG+e2BnNRzjtTw2ch
         HIYdvyTGIexzWTqYFj3IDP0CasDG7oCLVvUAj7ClKhoSDd/kYnr8rVzFi/W9SXEK/1tx
         CFf9N/4T51ubixzPMweT7bsE06hdcZqm4cEHNTZp5qXkrX/jwZvrW6/zcLbiYXnGZ6CQ
         8XcJBo5le00HkiQiE2PcckmMf5SdiVi4BkXV1p13j7ZSrMrrmTuwZNrMiWDCtQ081xkD
         mvug==
X-Gm-Message-State: AB4q+uHC0a1BHC/khSBk95YZAPA41XtGs5kRsSUMq6ZD8br78mBP8N47
	DzsGztb+DQTzIKM2m5uLKDQTUEMYf6oTB+sjLbAKNqTZI87+lBuSvGJBFl0sWoj3ku02bCYvskb
	t0fuZ/E3tcl1NVUT5W43yf0GINjFeq4LlDDBuADdPT6S2iNI/AsMw4tyxOweq4R5RFJnAm0HIBA
	==
X-Gm-Gg: AZFdTZcLFnmOQG+4LpzvHqw0ffDgOJgGuSSjUzQO00bYWedelcwEg4ZHcgem2O/oYQi
	CnTwhBqtu7LAzawLLleihLU5++7jG1K96Z4oBvWoHqd4Qf3PKM/kfjCZCcxDHXkUEBaYog3dlpD
	o0PJdQsXaiSYACHc41QHWpSxMWvw025bT1ivO7D0EVbepLnqvc3i0jLMGkrHj8wnBK1eR/pKdL7
	NPg3Sk9GUOORyqya+JAVPX0JRhGZx5xUjvmYpuYL2SpkMDYPJrSyUm4gpqzWEby0SUuU+/GhFcm
	2vlpQQdnmlsFx5QT15Tte9IHU3fQt3HgV3tj1wjpYsOtFh+B/s9dZdW/uy7Jjh2wWAYUurxUF9b
	brWhuiYIAlskfzb3i5tCgJ9PRwTpt2wK0JFo94HU5yicjNuoQKNiUpnbMZB80cZgMwXFCt6g4tP
	lr3cmo+d3+FF3mqch6IwifxQgu5FXPxwJg/1mz+CnxxTrTsF6CVgd3M24TKHT3CWiAm8zm0de97
	/Mften6Fy48opJR1WIN4tej8w==
X-Received: by 2002:a05:7301:1f18:b0:386:b8a7:a195 with SMTP id 5a478bee46e88-38a72215515mr5756052eec.2.1797565542268;
        Thu, 17 Dec 2026 19:45:42 -0800 (PST)
X-Received: by 2002:a05:7301:1f18:b0:386:b8a7:a195 with SMTP id 5a478bee46e88-38a72215515mr5756028eec.2.1797565541612;
        Thu, 17 Dec 2026 19:45:41 -0800 (PST)
Received: from craign2-mac.qualcomm.com (2wwdjfg1zthr1x8sm99l.ipv6.originbroadband.com.au. [2401:d006:cb06:da00:bcee:2b04:4927:64c7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a7cb3c919sm4685123eec.6.2026.12.17.19.45.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 19:45:41 -0800 (PST)
From: Craig Northway <craig.northway@oss.qualcomm.com>
To: linux-firmware@kernel.org
Cc: craig.northway@oss.qualcomm.com, nbobba@qti.qualcomm.com
Subject: [PATCH 0/1] qcom: Relicense Maili firmware under LICENSE.qcom-3
Date: Fri, 18 Dec 2026 13:45:26 +1000
Message-ID: <20261218034530.38799-1-craig.northway@oss.qualcomm.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfX+9cnyJC0nh/A
 Ol7IsgCQSHJiLbvVHwuxk0omwXR1KttkVZaPsryWDRimvqtdPZSRGqrC3i9AL/8uGCCxuC7vtEL
 RBizLU/cHsyl3yJh9B0ESn4D9HdctN8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfXy3oZ/d5BGKcX
 e5fVLS+YRa4ZI7H1Z+YVJCzLImx0el0z/h5KytALP/dW6gDuxbkSo5BDWJhfylhVOuxSeFaFq1Y
 MEQbgAfWhpdB7jx7XkPK6Y+m9rLgAy+ngnT2/F9mxkOTWO1j5Dw0q3bz/4m/46CCrCyc7D7Lk9A
 o8znSGuM4jLioUXJuSBSG1B9bdEzU2l439uj9fI4S3gw54ObmlEjhDP2OTHUQw4AkaZJpVcR/MY
 508a/sdQo/E6PZcx0TNgOl5sLEPoKKhaaAgBci3XMsmTpmG4TsV9Z1/rwm0YsitHx9fCIMBLqsa
 hJ+7OtWGZLe4ojkDKRem0MQ1rMW6ZfNQSGPF8J9FTt995a/J3vnO+UH0EkNxs7LkYvcnvOZRdPD
 QgXbXa6JURLen4OTks+8NJAxc9KS6/8ExA0u0BVzLN+R1E/9IeIB8AWFEJOX1n3kTkWoK2P3dKQ
 qg+YzCryE8Plk5hJ8LQ==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b24ac67 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=F8zQdZLZdRYUYzU1VKoA:9
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: wuBshx2SnyWZousdmi4zSh9wM2q3xrQi
X-Proofpoint-ORIG-GUID: wuBshx2SnyWZousdmi4zSh9wM2q3xrQi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180014
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

The Maili ADSP payloads and sidecars should have been included in the
original LICENSE.qcom-3 relicense series. The Maili ADSP payloads are
from the same "Version" as Hawi.

This standalone follow-up updates only WHENCE license metadata. No
firmware payload binaries are modified.

Validation: make check passed.

Thanks,
Craig Northway <craig.northway@oss.qualcomm.com>

Craig Northway (1):
  qcom: Relicense Maili firmware under LICENSE.qcom-3

 WHENCE | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.50.1 (Apple Git-155)
