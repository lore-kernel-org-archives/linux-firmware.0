Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA34606A321
	for <linux-firmware@archiver.kernel.org>; Tue, 24 Nov 2026 12:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UL2jhKho;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fpxv4y8v
Received: by smtp.kernel.org (Postfix)
	id 7CDD51F000C4; Tue, 24 Nov 2026 12:09:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795522141;
	b=a4xCF/Fl2voHAn+LEk588MvF9sgaOwKLoPDT5fON7OZEfCpeK8zoa25AeB/tPjkCQw7W
	 9RmCtkTMyN1BGso5/pEeQwEsCPLE9joTlGKDKbyMHUokhvu32czxmKm5+fmV0hDv+Y3PY
	 a3yUuFxsC8D/lzzQgCU4VuZy0e5YylBeJc6ydyYSXoJmGDJznQlQrM8Nxxdiuo/cTKvmx
	 HxTOEeVpGQOHGcxDpJLk864+oC0nzmOb4JIq6Uyr2GHbRRtcViLPqOEctZ2P05XE+rDGM
	 nPOC+fbQ+ub2XTNg9Xvh9ZK8w2qn00rejfCQaXRpUybDFv8VggrU8+tH1Vx2CxaVM+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795522141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Z9K6H5WjLgpSxWJOQFwTTlHkCfQDejWWzusqttZCli0=;
	b=gpWwUgFXc9bA1ooTDRT3RV4gcBOqZKSfkeUU3XrawNPXn0dcxcBuScVg50mKYyADmaVs
	 yiB4RnBPcbPxf3sk6lKOC1AmQuADQ4/m2GKgoMhIGuCiibnSTV7wQ2ksWlH+XctELCyn9
	 Wz9dr1DmcJY1lWaZukCmrMUf+gcW08O2rvqLI0uxfUkhSj3zUN6fDT71jJoNL/vCqrsKG
	 8Lb0ciINDq1V0WPYNgzJz3avXWl7WqI2VS2/zki+opqYhTlM7ye22kDTpgJqIxW11J0go
	 ik4WjRj5mYZX408q1m3yzAuGhQsttdj+v+meKuoCJ0dvZl5RdBE72XxwEKWEWqGUvOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UL2jhKho;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fpxv4y8v;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 94F4E1F000D3
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 12:08:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UL2jhKho;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fpxv4y8v
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 94F4E1F000D3
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AOAusTo1291766
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 12:08:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Z9K6H5WjLgpSxWJOQFwTTl
	HkCfQDejWWzusqttZCli0=; b=UL2jhKhobcUnq4Lhe0Hvd4taxY/1El1AG2LEfz
	P3R4/ZUFn8YduRZD8D9QBvZDnt55ZO9qPv6A1FHoZv49x8AX2jj0M7SiWkL7zacK
	lTgBIvjdT2Bczi1c4O5ukprAiV/8QMUJUjcO8DANcCRHHkdG87ymAMu6uMCf9ono
	gutCwCHSWXfeaj/QZL8xU1z9lDcrwTZpVdaxmHM8FpKhahWn5iJmux6xt3QTZnyD
	UYjZL/xc2Gh42R8y+QDoYA60S/3xFrDTBMJljdJv9YCQ9EDzm7CjYOJYGDP2J8tJ
	cHKN9nYSnqSGb+CBSLRU3qyAZTXHvAwooMSW7+dsNRT3tLKg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j4ukrbkd0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 12:08:56 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so623669eec.0
        for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 04:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795522136; x=1796126936; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z9K6H5WjLgpSxWJOQFwTTlHkCfQDejWWzusqttZCli0=;
        b=Fpxv4y8v7P/8nfNFiXS7kLuvVMPSOffjLtfIzIbY2SwqC4+HHx4rtbaNDQH7yH5wyz
         OD5OF8h7//huOr+vhU+lDFBusP15HCVDAHsxknK3idRpmuPpiA3Jj+rUJkbgW1Ehr7Xi
         5IC++UZInSM4ScvfGkI+xW9C8v79PGGdRmUkzRrdYLL6zH+umui11EVQ0UdQu/ugpi3P
         FVG+rxGaUlzl2T83B0wTmpH+taS/VPTYwsajSvrNa9T6dsHV1XtNduf6umFoz9nyZq1B
         wDO5I7g9dnu6+rz6RzfCdcRMxAXeeIT1tqj+HmozF4InLsoHamFyqfpLLPqhisDafJIA
         VRxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795522136; x=1796126936;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z9K6H5WjLgpSxWJOQFwTTlHkCfQDejWWzusqttZCli0=;
        b=RMaOetp0D1xd67AvI0jLMYsQhhOg9aChew5CUImXFbZbkaZXt4Gev6hsmUvJCF2L+8
         NegDVi3kGgPNB2hphQTeuFQbxKMVWEONS6w9fBukU8bOiZX4NmF1M9Cf4tHLjKGHSX8X
         wkWmcKUxAnTDuNrwhpqXChG1TyGRzdbUtKOnSoWX88g1Kgg/1uhT+1tpmHQBs6poxKMO
         BzIJK9xrFdIFdC2OerXKpaHJql12/rrVYYox+y5R9bh2q9KA/3LllAIe6Ye6Lnex7XxS
         2cF70gF7dQaW47sh62Pz5aV78in+t3YziReJdfu0W9p7F12lHs402QaFWYP6dTgrrYZS
         EKyg==
X-Forwarded-Encrypted: i=1; AL+hErF0ZvGAYOvQZkeBB9cD5DqxnQeoiMKxoWWhIMvuilONA68ZQ2rqWhwaQci3RNFXedlkiZkdP6aP2ylyUs/bWA==@kernel.org
X-Gm-Message-State: APuU4Z9hJjltPVNhrJW2HxlJ0aeA/2l2UmW3TPyP0WDknb/lE2Kzapnv
	xyp5wowA5+b3q3/HRAv8QCTBdCnDbR2Ng8A4f64m2TYaShgq1e0WtPfdu4groHNNSAU/XhOvhDj
	opP3n0s7aUS6N4y6PqBTlZE/jRACUJUsWyttnTyIQ4Jda6dCCx8LJFsW06jMzUMc=
X-Gm-Gg: AZFdTZed+8LIyUTt1Kl4n2KF2uU0eJs9okJJ0gaOloHhFjrwq5fxjfiXDp142fNJUFl
	F4dujlFaaoJ9veDAKMENm2JC5Z7rwuchT8VW4onTxHoAIe0JxW6CCJZpcTSt4QfrhvgHUFtJa2G
	89/EHEsAHNLNsMsLu2vERAd7rs2Wxn0mRyV6g7xBr6ZZ6C21McunO30l1Hf5tbodoUb9We8ztHe
	Szc4fCsvANGtG9BgzH1ZKXgde5hriS8/rSaMH8yyctZBBZsXFX1ImZTamjxZAVlxgKDoJ6dHcTE
	LCiclL17QZNcWFvWZdjzJ3W81d2JyPxfvP4xDKD10NwZNFyuGlshBNYANstniUeIaEf3Rq8Jlpj
	DA9gmm1CNadNDuiyeEEgY4x8+gf9OvqEfdFT1wGExzGBsVV9PIfhfj9WwVRzQGZNUv0CFd1RtYW
	Ks7w==
X-Received: by 2002:a05:693c:8813:10b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-385cbc595acmr12709025eec.15.1795522135617;
        Tue, 24 Nov 2026 04:08:55 -0800 (PST)
X-Received: by 2002:a05:693c:8813:10b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-385cbc595acmr12709006eec.15.1795522135066;
        Tue, 24 Nov 2026 04:08:55 -0800 (PST)
Received: from [10.219.56.31] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm78863456eec.3.2026.11.24.04.08.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 24 Nov 2026 04:08:54 -0800 (PST)
Message-ID: <32f214cf-fbba-45f5-af69-9b8a72853b13@oss.qualcomm.com>
Date: Tue, 24 Nov 2026 17:38:51 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-firmware@kernel.org
Cc: kssb@qti.qualcomm.com
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
Subject: qcom: update ADSP, CDSP firmware for eliza platform
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI0MDA0NyBTYWx0ZWRfXwIN7M/eOdM3t
 t740OykG5PYl97h+qD0MEspg2AYoiQfcqKBHbgpeLRY1wxDbdqM231SugFALsNTMJsUgSlArkGo
 CLojp4L+AbItSt6R1LFTda3JskrErFI=
X-Proofpoint-ORIG-GUID: oadO5FeL2vLb9tGC7LOmZVXvb31ICvK6
X-Authority-Analysis: v=2.4 cv=M+rYuCws c=1 sm=1 tr=0 ts=6b057e58 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=qC_FGOx9AAAA:8 a=UXI4rCcyJQlTlTAdzDEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI0MDA0NyBTYWx0ZWRfX5ZC2xzz2v6E6
 HnEuTIVqcflLFGu4SWhNmz+WP7XwLHdWxQzkzh4/I20yx0tXklPCNaCTm1f+mE5Ne7pmACqCL0W
 D+2N3TFtbfUhScVZrge5Iypujgg3rlr6cB6X79qAWE139PD+kdMdubQb+DShbUcPreD+q+mZK/U
 gaJaDZiZsh/QorsqefOarJtznJkcSaUdnv87fsxq/BpnAXylUZ1OujfGEb8DwrIEUy6Y6QnWFSP
 WmzrU7MeXzmkddV/O7E+5RlCk2jx04DaOCyUYmCo8uHnNXsZdz1WF6H52Nfb345WaaR9yNhffRE
 CXo83KNEI0Rg5UN8RRMFywh3nNv+N3jrA9LbX+s1Kzc/bm5p/QltLejTmON8b6HkVreiR6jo8y8
 3m1qb6T3oZam5uFjvFjPQFH1vOFvdVgUvmUqs4zF/vm0tcxdmJZM9LOdEo03KcMbyKzvuLR7MV6
 wYw2PF4LawV4y5zdc6Q==
X-Proofpoint-GUID: oadO5FeL2vLb9tGC7LOmZVXvb31ICvK6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-24_02,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 spamscore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 malwarescore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611240047
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 9a364ea424155016663bfddcb37a64af4a1fb927:

   Merge branch 'clo/dsp-fw-shikracdsp' into 'main' (2026-11-23 17:35:10 
+0000)

are available in the Git repository at:

   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git 
dsp-fw-elizaadsp81

for you to fetch changes up to af79a85d017e31336050187dd1d13e2feabd46bb:

   qcom: update ADSP, CDSP firmware for eliza platform (2026-11-24 
17:33:34 +0530)

----------------------------------------------------------------
Saddam Patan (1):
       qcom: update ADSP, CDSP firmware for eliza platform

  WHENCE                  |   4 ++--
  qcom/eliza/adsp.mbn     | Bin 15640632 -> 15644728 bytes
  qcom/eliza/adsp_dtb.mbn | Bin 151352 -> 151352 bytes
  qcom/eliza/cdsp.mbn     | Bin 3645864 -> 3645864 bytes
  qcom/eliza/cdsp_dtb.mbn | Bin 44856 -> 44856 bytes
  5 files changed, 2 insertions(+), 2 deletions(-)

