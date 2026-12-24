Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3180606A31A
	for <linux-firmware@archiver.kernel.org>; Thu, 24 Dec 2026 05:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BWXF5kUg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IekYmNCE
Received: by smtp.kernel.org (Postfix)
	id ABEA71F000E7; Thu, 24 Dec 2026 05:59:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798091951;
	b=F8jHtnALwZkrhR9tdrdMvlQcYiZofpaLA72rTsaokgUM9Zb0CtQtqZKKZAg5JOaCgGGc
	 RceMHE7FPTi93kktmUTsmMrPt7mMe4A29StksK/duC9w5SPtY+3U68LgONNY5AaS2hLKw
	 i4WCMO3tTZOyW9HFAftenaPY8ikm7BA07E4WCerR9TWaSfSnVBckfYQibVui7zKKKp8zv
	 sp04CptJnSVBrtILHTJ+Mh5qmeZpIAxjnIqOPcjvLMuipdhwDSMDoAqbPWb6aFCR6ex1A
	 JTg5VXXKxMS6Zkl5TlPpZ6J5tS1JD2T+GBrzucNENckCCQuNfWNIkvKaSWWj5ZRwdCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798091951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IPh97GvtYKwC6WWbpsS+GJbUhefcRpuJBDr1rrUfukU=;
	b=TWx2KsOfG+7FN4YjqsO1GAq4YqotGGFTGGEB6A5cVRxP8+/53D+d//uJGbe7nSi1/lUQ
	 Yf24qsEOOnULFsPLSSCn3GbrxHz2anapVM+12HnSbJuln9HbvPFB0z+Wvkh065hqljbCP
	 PbWCBu1wN+itjlB4B5Hsfkg7L5uzlp8j2+nzn9VpD/mmePrAAGQKZlPwl+g09jjT968st
	 qninzqZIi0GMC0U4lp4O+7GbEDFN/kL+glNh9IbccGAex30iMbV6IOSJRjRVRq6T/hBuU
	 zIF+Gefot6dPFQSLMW4Qgz2Zt13vEmj7XtJcsV266E3PN9gR+gU08pttrYGcRQmb1Og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BWXF5kUg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IekYmNCE;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E4B551F000DB
	for <linux-firmware@kernel.org>; Thu, 24 Dec 2026 05:59:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BWXF5kUg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IekYmNCE
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org E4B551F000DB
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SNRD1696248
	for <linux-firmware@kernel.org>; Thu, 24 Dec 2026 05:59:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=IPh97GvtYKwC6WWbpsS+GJ
	bUhefcRpuJBDr1rrUfukU=; b=BWXF5kUg2Ma6tktXWm8L50IhK4VNOTKgsxTACj
	Ox2UOQ5x5EQVeabvrwYwfqWBcXcAUp7H+3koQNddRSWBqtA9tr/NHOZPeCFuEqkr
	v4tGUXmdk+wUrFeAkkeJdmx/FJhdPREtpRCmtRbeiKIRD6+wjxlN9GFpYI12Tv8N
	byLTj1ND2XSYGxDq3A+j4kDdZde3fHsYLBNfQ1mUAHIHHOhNo1e5KKInlFzGGm3I
	hLXRtzwLKYWCa1K0VFdvMDqQb+syWrmGEF4iUld7keTiyNX84j24IuZialmLz04W
	jPVNZv0WRvGXk0of7xEGscKA+1FO/qoD31KpxB0Qisz8RbRQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yuen8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Thu, 24 Dec 2026 05:59:05 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so1936201b3a.3
        for <linux-firmware@kernel.org>; Wed, 23 Dec 2026 21:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091945; x=1798696745; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IPh97GvtYKwC6WWbpsS+GJbUhefcRpuJBDr1rrUfukU=;
        b=IekYmNCESptL/HYXpBfBQn05Xr1BjU8rXrqEoF32yUmpA69v+i3F01vZM2vy5Qh72C
         CLNPqnQPyIhVhMeHMnFhGNlVCKPRbHgMz+jU9+9nfDhVhYhsWucOZogPX+8isDxuIJ2E
         fU8GNEybWaZ21b5IkizLXuMIwTPGruO1G/m/iDntit/k1C5jORvISG4i/aVsiFlMpAZx
         yBZnwbMhObT3dUz+QKjJlSl1muM6ZVDNlW963WSkYaiJoIGKxMn5QayHUlssfMQ/5u2M
         v4D/K2KbRgtp/L0QevdO+3lJqCe9wX5DubBhZ4ltCXc9qwoEqTrA6wb7IKcTkm9AEzwf
         JC7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091945; x=1798696745;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPh97GvtYKwC6WWbpsS+GJbUhefcRpuJBDr1rrUfukU=;
        b=qHvRrRcxmun7FbYgikFMAk2pTMWZdqtqR6j4sAiNSdLJEEH25ll6cqow8qp30o2GxV
         BwPz/Oi1hi7tL91moN65Dd6V4O5Y6pVmmhK6mjQfZFqdhbr0DbP3zYmllyghsI1VU54d
         erv0hc1ahjdVt/IDW89uQT/H58rkpPnuLEHh2wUhq7i4eUat0GBnuoUdhYUx6Jr5NNyM
         CwkL+oEzvHnKvnnHYlXkX4VgYxqgW0Tn3niCnCdr2i7E7OpAwwocG3AG3MprAspotTbO
         mZJSBayO7zncQdNsOqkmwyvrpYUpnTknNBBu6kjC3hGo2XOJSjp7/qC1gejErFkhxaDt
         xQNA==
X-Forwarded-Encrypted: i=1; AL+hErF8KRBMQhgDxSCPVCxAwC5Lws3mJYXtnT03rILWBXjy7HwixS5laBeNEFfLzn9+hlgxW5h9leEhdxBwubuzYQ==@kernel.org
X-Gm-Message-State: AB4q+uHnEieuRiMwwACj9nUimMFw/SiqP9TFfD9iQigA0mGA4u6+2zFN
	ReqqyC/CTcAQKeBWdbvnynXokMzYbox3sKWeHS2wDEi0oUBjyxSPlA9kV5Jo7VY9u/2PcXxt+vM
	2PgOE8V0kpxLJ/4jdiS86gd1A6E5u5l57m6rhiKGdBBWvUDRN7hJr42oVlmmMqL8=
X-Gm-Gg: AZFdTZexHkas73HFqh4+O2e+yfmtMjnm2JIucQePj1k948kTwLrzzYk3IOnpLwakKK1
	X6qqWhEI1Nu6Htg7j377iLzjFMsME6Gn/FbxnnNQ7Akmyne9XCk4TeswAQEPqRQzTfo63dOMXrg
	rNzXmmlUOGYS5NBsjPnztcuxTiTejNqwXijV12AGNd174CwKBZCErqJVQhOCoosj6SutafLZ+BN
	Yc4PZzc+G835oBMVQFKG5awlVBHdrOJq0gwgK58mc9VOf3krJWb+hE2nEVaelM9c2+C6Gv6laPF
	5ygmeWNdZJsVqSA/g15g8HfApCLD27ka5XFUsTmX/osTZ6cf5QnyGb4g86ozdP2cybs/7gj2XyL
	u+Dge0os02FuIdaMn8WuYw5nuZ3272IS2SzoxrvVDZnFJOM/dm+mC7WZmYGWgP4cIgzFGmOSsaX
	6R/mW5jmMDT+CNIGio3AE3
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6288342b3a.33.1798091944832;
        Wed, 23 Dec 2026 21:59:04 -0800 (PST)
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id d2e1a72fcca58-8f274dfcdb7mr6288326b3a.33.1798091944331;
        Wed, 23 Dec 2026 21:59:04 -0800 (PST)
Received: from [192.168.31.27] ([152.59.201.197])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm12260130b3a.20.2026.12.23.21.59.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 21:59:04 -0800 (PST)
Message-ID: <569e419c-331e-49a6-8a22-02d041168c23@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:28:59 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-firmware@kernel.org
Cc: kssb@qti.qualcomm.com, sbhavana@qti.qualcomm.com
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
Subject: qcom: add ADSP2 firmware for Nord platform
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: I3yNgNnJKbCXALY25VRypcEwmf3RLace
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXzq36rhyGxpvd
 g/6crkmQ3ePikbrqgYTDs70xmBWPh/oJIuSL/TSb6VAtTo9GMvzh5IBL07WO40zRf/KaUABgWXc
 VEFaXiEq8+95MXxEBqgMqj5I6wAyrXcRNMVAht1Gud+GPIPbv94HKakgZfdHjLgHNvHw6pM+uPB
 TsoEWIzAPi8IkE6ynE2JzWjjqfm06pwWqOpaUVwJYm82W69ByXKwf3KxXY4nfHNJhy9po7sDdeA
 MYdK+1UlhrnOa2I/YSfZfusMPdKWLt05tbtcVpa5W32vpjgE9vQ6lDq7B7xjV1zFYwxxByLQ0S7
 KVDYS+LD2l3zRONf8AzMrg8xlV5+Kp6w0GSXei8iG20rbgt0ye7wRJrl65H4TYCl49mBOOhgvd2
 zvGdmMMA1mHkw/srSjd7+1ncgKMecuk4lidUS3NDkcYInhtTIVo9laTE6EfjXv+DtdxF/+u+Lti
 RVAuF+TkssK9TNojI4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXz+i6pXruR6AW
 486h1wzX9a83+D1z8fN8vVQYFBmxqdN1WluoBPmnZSwO4TdeCvMwvs8S0acPx2bIdfJ+xSm6p9F
 OhhSvkokZMO3F/CNcmATTe+jbFUW3bA=
X-Proofpoint-ORIG-GUID: I3yNgNnJKbCXALY25VRypcEwmf3RLace
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2cb4a9 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=UNfIsW3sif9UZaP7hqQ99w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=qC_FGOx9AAAA:8 a=gdXpbrLxDQvBMkfee0UA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit b50f6f2c307df1b7338fae0122ba8fc37df819e7:

   Merge branch 'main' into 'main' (2026-12-22 09:34:56 +0000)

are available in the Git repository at:

   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git 
dsp-fw-lf2new

for you to fetch changes up to 46a6e660239d9dcb85f808ec543f2e4e5f0ffeea:

   qcom: add ADSP2 firmware for Nord platform (2026-12-24 11:03:27 +0530)

----------------------------------------------------------------
Saddam Patan (1):
       qcom: add ADSP2 firmware for Nord platform

  WHENCE                  |   2 ++
  qcom/nord/adsp2.mbn     | Bin 0 -> 3376064 bytes
  qcom/nord/adsp2_dtb.mbn | Bin 0 -> 40960 bytes
  3 files changed, 2 insertions(+)
  create mode 100644 qcom/nord/adsp2.mbn
  create mode 100644 qcom/nord/adsp2_dtb.mbn
