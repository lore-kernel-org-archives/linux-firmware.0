Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B59606A31D
	for <linux-firmware@archiver.kernel.org>; Thu, 17 Dec 2026 09:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lv21ETYU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tk2Ovixr
Received: by smtp.kernel.org (Postfix)
	id 619361F00936; Thu, 17 Dec 2026 09:39:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797500380;
	b=ua9udBy5wlPLRiLf3dSXo6Aw80Cl2hq32HBUnsr/maLdLjuylJTTqAjka/wosfZz9j2b
	 BzzchzOQRibTTtTb/cU3R8XcHKfwsIuVAZ7Tw5p8kM3GDbHddnALi1472zenDpCjNIH/0
	 xPGrgFQeVfRVT5tO9PEyS1hiaXclP8+3HbwhBDSkU9Fj9V7vydgwLN/jNZ/XSErmZmDIm
	 jUe6fq192mZcHZlP8+QnONTb2dfn3yxHspNiWLTpt3gUlJ3yoqIawui2Kba7s7YmXmGT7
	 /swtMK+AmUI6leF1PtIJ46BRx9FoComMeO8J3kFFcHOMMJxj3ESBoc1sX62pp4EdRiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797500380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZVWlKMA2Cn0kVcxNrtgf1pnB29PHJTNezfATB6cYOuc=;
	b=m7krqcrjmPMBrgHK7TabqSyxEr3PIhTxyxUwJD+nT36bqMi4VAFuP7PIpeKj96ZhxpBj
	 cmpc+9y7aoBxH5W/BhcnnrFIUXdAIYM9JklxzyAgdLDrXSUWTG+4lZt0PzLfDjFGnEhr0
	 9tjiupq2j9CKxsRKy1laKERJ36TTiLHfBK83Hx8UsLGlMw20pq61IcuyL4OXQHJJS6CiG
	 MC4MTWljEIqolCjpFByFgvr3B5VfHuBQ/KWwexvASiOiCYYGrYMqJMJg4n20jq+frKtUX
	 I2NEt2022C31xEJZ91UvHV/j0h/mis8r9jKi+iusV/5zPBVvwlnCUuqZTIyruhoJJlg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lv21ETYU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tk2Ovixr;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A10D71F01565
	for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 09:39:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lv21ETYU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tk2Ovixr
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org A10D71F01565
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3ai2772772
	for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 09:39:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ZVWlKMA2Cn0kVcxNrtgf1p
	nB29PHJTNezfATB6cYOuc=; b=lv21ETYUOljPp3fCp2gUwUpHYGhuwHruL2uTep
	5FAJrCl1EUk9/zga7aTHB3nVdNLA685dBEPV3NrRAP9L905ziLe4dXnCnTeatXao
	O/P5XMNPoB/g5t2pZ9padYr/i6dMZXzdLznsKY4UpDppaSufxtCO0HHQcFzUyPU8
	7uHRJn8qItrS5so4ezBrMeyHZZPzyQHgO/douXuyhDwJKML7N9fDqcDz6VnhP9Ek
	xNJZ8Fc+LrL7LEcg8KKrDgCZTft8E1Y1Odc1NeS46EhYWUfk+eyjzoOcPeLUd8KI
	ONGJcD1WO5Awb/bJ8s5iK75qNvylFXKVN7GLOMxG3TnmZvyg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e381r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 09:39:38 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b60129a46eso585906b3a.1
        for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 01:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500377; x=1798105177; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZVWlKMA2Cn0kVcxNrtgf1pnB29PHJTNezfATB6cYOuc=;
        b=Tk2OvixrsfIZeCGjCnxVK6o6MX7txiiv74vCEFoTviNBr+Oznd47afVWg6h8uMLzFr
         bQclprHxLZToO+9IYD7Rif7o+6DQ6/1h/HY5ctOPz1QmmThXCKFjdm6b8tyeZwat3aUs
         4pO2E20nkJrqqIaRfQh0L6k6gbpwEidJ7hK7rizA6NzrOo2S61wI/QDgTvzldwqfY6C1
         jBYte6e1yJL3mIoFWmDeJ8FM0lLITU1y1RkxzaepADcw/366JTDGOWX93535k7qCCXxO
         YN6lFhr6zRRzllUazq/jDuZedTSo+4vxSCgr1b4C2jdDKPN/Fi/Q9NVjQytEavexMnV5
         E9kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500377; x=1798105177;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZVWlKMA2Cn0kVcxNrtgf1pnB29PHJTNezfATB6cYOuc=;
        b=vOtfrWkdC94GrWhqpb/mhttuG86J7PM6X7CFl0AN3DonxLt0ODI8YnGrzVdxrjSulj
         9Jo85mzwqKMt4rPA/lJPyOG3tGX7G2dUhIwworOS27LHai1vMyNzrAtf3ysnVIY0xVUp
         qXOjk+WWKmUoB+KdOYlqpq0cVcAIoKWMAGfQJnGhNMWSIrSMPfsIibO79LMnegV1GPqY
         Vt98eNJ8wfMhUUuZO1pRXY8sNoWV9eGQbONid53QlYuJMFYjY6QVnYuKwME4akLRejFY
         mQH0f9RNz3bFhNNyendDY/uxUSibywIrHCoJobk6LebPbsdg6LA9IHliGBlbZGF4Ur73
         fMJQ==
X-Forwarded-Encrypted: i=1; AL+hErF9IpP5eJpcIGuWmw75kuo3k//ydGjAK21RuMxCvlN5OwytDRF/KrtAwSY2TYHwcriNOETBrfYyc2fyqHGKsA==@kernel.org
X-Gm-Message-State: AB4q+uErLsTTOQzkfrhFt/cnOclU730ifICkOtC6lOxG1JFsHbqDPUun
	32zkuuIzNldN14oHDvWFzZEBkxUcH7bQfH/24uCy1b9gAsCsAmHvz6Ms9PE3Y8rr5bMIkYF/J+p
	h8GGVahDjp1jgFD5oBtB5w1Geig4C8lWpm3JmhwUJY+e5zwGnE90Sqk4rn+3c0Y0=
X-Gm-Gg: AZFdTZeP+SC2a8rMrH/w2e6aaMJKFomaKMXTsiC1bUWLxq76vYlhnDLs/OhraT+Yr9C
	P8EM06nXUNanpudsD/YqZSadwUZLYd2Fs7Dx8FsSGrgjtGdJMzqOUu+WVgIH9/CSUkNCd08pMOx
	BmiYgxE13ru6BrJpzTHEDA7vhGH1LfPQisWxVcOTiBzNj094tTPXRXWQOe220Lkn6c8wxBPx1Bb
	HpPVVdv60F3XRf7CC7N2Y6cMcd5EQWw7Dwo2T/KGSQ9UoQJepO7YBdRR3n1fwgUvlosSu2CILrk
	tO7Rfk3QHPIJTznQvRqjfAo74tMAcWBEoma/rS+vXtmDMZ2ddWvrH6I9QamVt5riPdPN6jhE2FY
	2Qp1I+17vLYCYyjIKMcHu5ZXzYKUvJ+GOsEG5J1YPSPGDJ084uB2EfEGD9H9fG9Ypcd8g0GRgy+
	F8U/7pf52FTdop
X-Received: by 2002:a05:6a00:14d1:b0:89e:9084:b02c with SMTP id d2e1a72fcca58-8f213084ffdmr914673b3a.48.1797500377321;
        Thu, 17 Dec 2026 01:39:37 -0800 (PST)
X-Received: by 2002:a05:6a00:14d1:b0:89e:9084:b02c with SMTP id d2e1a72fcca58-8f213084ffdmr914654b3a.48.1797500376714;
        Thu, 17 Dec 2026 01:39:36 -0800 (PST)
Received: from [10.219.56.31] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm7700208b3a.5.2026.12.17.01.39.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:39:36 -0800 (PST)
Message-ID: <4e477b4f-41e5-4769-b668-3e55215e694e@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:09:33 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-firmware@kernel.org
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
Subject: qcom: update ADSP firmware for qcs615 platform
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23adda cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=qC_FGOx9AAAA:8 a=iDMTR5E8iDg5se0wzBQA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-GUID: fzJSSP3BIMmmkxulwgYLzTlxb_6xilvD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX/MBI57vsw5sr
 LKqTVerW6iYKt80ZuSylosNoT7BoLVwl+0DGFHVBmDtbL50dMfLn0LRi3VOXwtnwxU3g89A/qw3
 oG+UCAkyDgOHzJgmm3ORdvGInu8KxUk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfXxwghXs6THcOX
 qKluYw9Jyt0W7AgjPfd9mNTcxsKG09G8nDFaKEFNTi4ts1C30ACR2TKdyJN7hplxttC1A/iawCo
 sKySuEtNAts/mTtOR8N1qhry9OT7KGFkZ3gSb25PNP3NW59anQiBXVGVBPauDFK2j+ekUnNHu+d
 /SF740fRYir8AoT6QsWVRaLmcR9CgRwfLfylOG1H/jMFhVOslnoZJs8BqHIaV6A1IjsXLJrH74H
 IwvIUTq0FrG02hwySousaEuQiHqIgMiJK4gBv1qWwk7vHP2JMX33iKJ73Gykxfa5ObUNEmODAoj
 90DsEARMRFf5AFuKMUV4US0TIP+vnI0Iylbh/yd/9GH0WI1QXsPO011QbzZByCDGlO60mNKybM4
 422vQ6RXzOfK/gqoSESsU6olkN4oSckK24QZApvl+cSpaIt1THB2VZvAmlG7oMrdMHuYHLYhTIP
 vxmets1KN7Z0H3xBpDA==
X-Proofpoint-ORIG-GUID: fzJSSP3BIMmmkxulwgYLzTlxb_6xilvD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 1dbd188c9fe73f17fb5666b0bcdfddd41379686d:

   Merge branch 'amlogic-s4-vdec' into 'main' (2026-12-17 02:32:17 +0000)

are available in the Git repository at:

   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git 
dsp-fw-talossensors

for you to fetch changes up to 3675be8e9f97734912f6467948338c878a840acf:

   qcom: update ADSP firmware for qcs615 platform (2026-12-17 15:02:39 
+0530)

----------------------------------------------------------------
Saddam Patan (1):
       qcom: update ADSP firmware for qcs615 platform

  WHENCE               |   2 +-
  qcom/qcs615/adsp.mbn | Bin 8532108 -> 9277318 bytes
  2 files changed, 1 insertion(+), 1 deletion(-)
