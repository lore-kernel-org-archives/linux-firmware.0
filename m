Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93F3606A32F
	for <linux-firmware@archiver.kernel.org>; Mon, 14 Dec 2026 10:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kKamjnDJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4cwpbeL
Received: by smtp.kernel.org (Postfix)
	id CAE191F01565; Mon, 14 Dec 2026 10:07:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797242850;
	b=l8rqbqrqmD77xbyHZG30tXMiiaopuj39mLWzDtdr3SQvpNMowjgS8RtteNrt7jJ7BpLn
	 FMVGGCaMN8/vubb4nKRM3+d45a3vzlxTlSdc1MgwLVYB6epQRGvlm593GuPH6iV54r3g/
	 AcbwBVEsmcVo+sZpKzvMLvehFTBUghmtuJ01L3yCHXFzNHfjmWk9Mjmk/M9uGGlpFUPX6
	 UkMXG6hdjixO27GkgWeniVub9EO5QH34RSX4vsKEYBu8nEnfPE7wy9Xjil885xnASx+aG
	 o/Wq2ZN1oywu+//N8gLuceQ3svBtahNq6LmuLfMSdQBB+vvmZtPw4tnGSRYtk573GTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:References:Content-Language:Cc:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ED15Q/AdxbEr58IbBk1PQjwVqIfwyaVLRXHtJR+Zz5Y=;
	b=rd3UMH2c1tPHiC2z+WgQiVodoPtrqMuf4yfDwK8SIVNjXT0j4dUgWUc/kH6egP3Y2LyJ
	 wJG30jMc5OAyYicjqvv+JphewV55s054jLqhyCFdlsx9uy3Oe39qPOemSSJbuqV4hhx0i
	 LwiuM4vGbArfc7mBJMY0sxp8BhwQ7noiX5rkLc/GAdmQ64eVobhJLkYSzsJllxT7442g1
	 Jjm373UIt8v9F6GkD94yiX5gUquxUBWugxBnIJMWdnc0cwX4qIjJFH1bhxOXd80tekSaG
	 WolfTNZchGalOfuXzsPbplE0XXi43315OFqBhdeiJzVQvBS1dcJqMdZvjRDxT2/rfOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kKamjnDJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4cwpbeL;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8779E1F01567
	for <linux-firmware@kernel.org>; Mon, 14 Dec 2026 10:07:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kKamjnDJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4cwpbeL
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 8779E1F01567
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8vgnv2988463
	for <linux-firmware@kernel.org>; Mon, 14 Dec 2026 10:07:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ED15Q/AdxbEr58IbBk1PQjwVqIfwyaVLRXHtJR+Zz5Y=; b=kKamjnDJi4EuhZ5z
	4/r+jc+xcB5sfA9/XSYrdwvx0N9CMRRmr9yZVGzjN6iv86lo+xKktekc7FZc9zXp
	hSDHBADieKjXFRhe2nTR4VsTVQtSVvTWV6CIu6D6NOmWTrGdNqsnJNCZqfRDiIcR
	Oj+SCeZZE6UO6RD7O0w46oXgaxWiPjfSHVxrRH/dU9jEM6IT8dh9+FeSqPOrvfmQ
	e2d5Xu8PcUqcHxkuRYERnOBfHTNPBm/hraEwueOm8UAIi8eFPfvUmKy1YNqLYYml
	/aEo9KdzSU2nqJl+FAp/EijZDAOAG2JOf/Q6TN93DeX9nl3nPbgfcflQGhI52XVi
	rdxPiw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd989a0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Mon, 14 Dec 2026 10:07:28 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso30700255ad.0
        for <linux-firmware@kernel.org>; Mon, 14 Dec 2026 02:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242848; x=1797847648; darn=kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:cc
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ED15Q/AdxbEr58IbBk1PQjwVqIfwyaVLRXHtJR+Zz5Y=;
        b=V4cwpbeL4sQP3KjJIbdKuGDVSlSnX4cxGRICsZYZjxsM/gdXhOz5kmK4UpxneJC48H
         1yzxq1QmxN+NT74t1gWzhSKyy2k1+02LA/ykst3GhuXBpZNrTWq+2VyYnbkEZX9E/C2U
         Oy1zw8lzyUwurCij9Spe9H40iPosq5GbTN8TiWdnUaVbgHlUdeAdLF3GWVvxUdid5WR/
         1aHWwN6jDPNDUFzjnd+IGrlt7PXgOSwVcNiZCz3B6pyIZSYFhA1YiQdWJyiMCVm2mg+w
         lObJKBXLEB5ox02XVSO8olML37oD2mVuVPuDuiU+dMMwPa5WN6AYGSNGRzowb3VoEUtz
         eI2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242848; x=1797847648;
        h=content-transfer-encoding:content-type:in-reply-to:cc
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ED15Q/AdxbEr58IbBk1PQjwVqIfwyaVLRXHtJR+Zz5Y=;
        b=f6g+sbG6XBC2Or7AMRFOpJBzVDElsNMNGmYoI3PuEAvZOLWxUFnOf3QuTC/nGyBbbk
         AUfyPIV/j8QnaI+GdCdxVEpYHPnIA2IrH4PLOanfu7vBFqC5YRYZSc6MtlzpFHZqX+H4
         Qa4LvApl7ubXhZrX6fV2hiQpyhOvWoB9QSRJ187noyUWisTmUBora/1uVlcXTFuiEbBp
         yJAj0AUqyCCetST2tyc/dQowJPPzI9BBtLckR99vFasZ8iyES+DbIuGgFikWOU61xc0c
         oVj8Lj3iM+tCee+i1BUkVSvI36Hf5pEV98WIsVmV5yCe//qEkkZqBKJPxZE3ilMYATf8
         WCXA==
X-Gm-Message-State: AB4q+uHD8CPXGSF9Tw/vdzvpJiFj/ByUlaG5yRGReKpFBhGxSamB1MKY
	3y+oTql+pVeKz6cvGTMzrrUEacUOwI1sYeThp71INm8b3bds33+7SN8zRDofSkXB03BiO1Jtwfo
	sGnIRfqD8qf6wSCb3gWuVa1oSjNokXiMGFUUiL5Xce7njoEG2F7ob9NG2N7kBS8+SWc/9n10=
X-Gm-Gg: AZFdTZc5vkv9NHuwrq9GB/jMQJ5wxKYOkv6bk9evLbuK2HWwUavaLdxFWetZn4svUyF
	VLV/TE8RDRREB46eQ+k1LQ8n2hDaXR1IhD18RJlWfSdWeD05E6tM6PCi3bvNbO/iaqyi+Nzfphw
	H5jiPzY+rZ5/rTIyZPiWEkE70T7wNlnqtbGQW+gjbL/TjZtH4smoOhHaGF33DkL5GTJJJNYIPx4
	y077AWiAdWLKKrvo3zsdYnQvCL6B0XuXcHbP0wnK89cVSwPSxA56bZDpeuZAcDmJjHE469WdflI
	ljdgl4BafkiQ3lECwRzg1zQIXHMF/nZXZS1yRrJ8Y2WEbi5/xlD10G5sWJZm+X+9gDzhJzOLJo9
	EEDka/Q3omBz5Wxzvt95PoYLm2tu5jn8K2e8pP3sTiT8ixZ9gQgFZhH/YTGYnj+A/OAePyb4WNk
	iG
X-Received: by 2002:a17:902:e552:b0:2e8:1929:c8e4 with SMTP id d9443c01a7336-2f49f5f70f8mr53865735ad.60.1797242847795;
        Mon, 14 Dec 2026 02:07:27 -0800 (PST)
X-Received: by 2002:a17:902:e552:b0:2e8:1929:c8e4 with SMTP id d9443c01a7336-2f49f5f70f8mr53865475ad.60.1797242847295;
        Mon, 14 Dec 2026 02:07:27 -0800 (PST)
Received: from [10.239.97.158] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb8299sm38951165ad.72.2026.12.14.02.07.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:07:26 -0800 (PST)
Message-ID: <d7e8fe4e-6ca1-4c2e-b4c9-536b77588483@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:07:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: qca: Update Bluetooth WCN6750 1.1.3-00106 firmware to 1.1.3-00107
From: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
To: linux-firmware@kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
References: <25dd92ae-70a6-4bf4-a6d1-f76585d96766@oss.qualcomm.com>
Content-Language: en-US
Cc: Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>
In-Reply-To: <25dd92ae-70a6-4bf4-a6d1-f76585d96766@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fbfe0 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=NEAV23lmAAAA:8 a=YJ9_mhDRUcpBbTkX_9cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: _Nnz3bbxbcVDwxGV-u6jzuMY55XE1doo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX/JH8XcmswV/3
 KI2gPAlGyQmOAkL+N3YKshHqYiMJHVan+q0tgDGOTj411/4UzgfAUCoe9X1zCUYQ3bc1BeXsoiR
 sQV400wf0MX70bEnKU3uOYKEPQbUdkafAZvRVq+UNufpp8q8QBWTraaMNZNwmNrAZJmqWBwQFgv
 UmafP1OMpjdRR/AcPZmMCTbov+d57ZK/+1+eZp5N6hA7XyuriA09RCkcPk9AQP2zZONPbIXuNX7
 ZJL+YTJtVrzPUfiDClSNy4TKz3HerQG+tuMugjeQGpRrE+45QgcO6ho0sOZZFp5S7x6lFPz44Of
 ElwZ42pc1UttsVxuGFwrD/gUg2YPfDXf4WJmqTeqUNV1ABYCkozKuVWnZnr7De/0WVQCorkuEqN
 fVPycMobgYznXpBiI7hBvacXT8zOE5CTAhf6bBoyxdzsiaGP+Cqnf13c2PALEE+sAHLZdwjM6PR
 oJqP8Ldqa84R3MJ7WhA==
X-Proofpoint-ORIG-GUID: _Nnz3bbxbcVDwxGV-u6jzuMY55XE1doo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfXw500KtqwpPM+
 sAA0qLPBoBA9MRon1b6FniawTLpTiKqxYucyAW4gR+ErdIjTBbEjG5FkG6BuDSiiso66ex4Ncfh
 VUNarbUW+w8xNCHtI1aPDys7elTVli8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140040
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi maintainers,

On 12/8/2026 7:53 PM, Shuai Zhang wrote:
> Hi linux-firmware maintainers,
>
>
> Here's a pull request for btqca bluetooth driver. Please let me know 
> if you have any problems.
>
> The following changes since commit 
> c756c4124c9e8c2483b6c07994af6a4199651392:
>
>   qca: Update Bluetooth WCN6750 1.1.3-00106 firmware to 1.1.3-00107 
> (2026-12-08 19:46:53 +0800)
>
> are available in the Git repository at:
>
>   https://github.com/shuaz-shuai/btfw_repo.git main
>
> for you to fetch changes up to c756c4124c9e8c2483b6c07994af6a4199651392:
>
>   qca: Update Bluetooth WCN6750 1.1.3-00106 firmware to 1.1.3-00107 
> (2026-12-08 19:46:53 +0800)
>
> ----------------------------------------------------------------
>

Just following up to see if there are any updates on this.

Thanks,
Shuai


