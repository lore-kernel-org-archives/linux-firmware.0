Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DFB606A331
	for <linux-firmware@archiver.kernel.org>; Thu, 17 Dec 2026 22:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E227ld5d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d/yQhafN
Received: by smtp.kernel.org (Postfix)
	id 965B81F000DD; Thu, 17 Dec 2026 22:19:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797545981;
	b=oeYCVxGnjwjeYiLTfsh6vpxFUzAWNtrnWQWX3CWyn7sSSB4i9r1yx6FN1eZmbiVDIm7m
	 ocsFE3yBcyxsTGblIP6qgO/l3shs4WXqcJjirOpoBN6U1eEeVsMgnCwtttpCLsx6qciLD
	 G9BJtsnWSMgoOM4sKadUMaM5eqSdIzrzDseQifexxxiejZzBPnpOaDV95xCTCagMTF0Fr
	 7mHqbTzxbwoGpJIlujBpheQ5uVe9P4ZWYAYsSVzS+mTx0BTTjFViDAZY7X/8VdU5vLh8p
	 U6aRokGxRrIVdYFu5vY7F3pjkZYgz83NNDQV2UtNjdrXgzlY43wtltL8DVlRFYqENbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797545981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=P+7LNjH3KFHuzorXg350ySlW42WAt3RaCpsINzTZn98=;
	b=BoLiY7nt+R1YKAeUW2m6gWR0xpMII5i+Yxq9kJf3VO0+ISrltj2tDCx6dSpdRvq9u0XU
	 m+1Kc7KK14d6uuiphyydeNN2QFiyWtHJcLaJqPORurVRKZTQhqiQb6LRfyIzdq3He6E6R
	 djpJufSDe18cFK+vxE3SB7XyLE5Fer1WDaUTfrlvkxImZbkra5KaVjOhIFny2Jjx2XO2V
	 BGCskYIXmVYLmMk6VdfDvtytrVLy3YDNNXeldPwN6GSD9YIsFwgonXj1bY9LHSI7Jaig4
	 6kIwMSKcCVKFlD45rcKLaTm88qyfpqdtilks30+es6aCXoMbTMvvwiqswCDmwO4MF2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E227ld5d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="d/yQhafN";
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F1B0F1F000DA
	for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 22:19:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E227ld5d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d/yQhafN
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org F1B0F1F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHLowJd524845
	for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 22:19:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=P+7LNjH3KFHuzorXg350ySlW
	42WAt3RaCpsINzTZn98=; b=E227ld5dEhyeoIiHwrHyoz+1TEGLo2jvK0hr99Pt
	ikyxF4qGMIaWw6q9o+Gd59VW/jM5iV3ps10IN1ccMn2wUb1Kvs707WkWtf9sfDz8
	PJwZqM/8gWGu0SEzg0BVr+Zzc8c7VPSD+u5evAuikOjyLE8dsQgwDmfjLoOL+5KI
	JD2dhlZp37OO6o85G7f6reeLQJjVF6QCTOJqH/wgSVDIWZMrVGlGkNTNys93xQa4
	9qzLMM95md7JeORV4DCV/AhWB+4mdRJoEqDS/oYXAzc4fHV64ypHYFg2ay4f3Idr
	s86CeBCBkKIajPze1KtnpMlEq1+4lI0PslebEWeGQQmMig==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ykq5k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 22:19:40 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d322fbso195016185a.3
        for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 14:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797545979; x=1798150779; darn=kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P+7LNjH3KFHuzorXg350ySlW42WAt3RaCpsINzTZn98=;
        b=d/yQhafN9o7g+jsqkmyqv9YKECFPZ53kss2vue68+4w58bXjpTEZ/jqhY/gloxyxu1
         g9aNO4w7C1EZnE1JtsJMLLmv6Cw/FVGD3F9zVKy4o+na5NrK/VafXjpBt95R0iQ0/76P
         8qB5pE6AqA1GazmnQrzBhRaNYOXgNlwq8i/1JwzAhUfeECz3AeiDgexu0FzNu7YMJHJa
         ii9GnDWGeW3jOTW/g5EtZlu5+poKeCs8Xj59YOhOaPR4Rfl6rAk0RfSW7DfFzN1gldfp
         AOvyBscn9aLccrXAhRUy4XZGmwgt/5Ck3OFujiDNEmFagaXqNXgc4EDuUBuqg+0lkC5B
         mC2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545979; x=1798150779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P+7LNjH3KFHuzorXg350ySlW42WAt3RaCpsINzTZn98=;
        b=PiRR7kVY0hx15ZVMSlVifGYrMzmCR1zRSHoKyYktHo8v8XrI/fv3fpndZDuBRcwv16
         NKrhIZMQZF/eNva9zy13YErNh/Dr97g4j8kdlxDWWWUGQeLchqrW3NhKzO57m0vz/m3L
         YTjD7bhPIixsVtPQdE+jI6XIIrhOijFIN2w/Y98mM+x8tOY3aDNHhmat4+mFfB9DLGG4
         bfYGAe4G6pSad7XDZmegz8NbLX3q9xwnOi+zN6xFCQL2HfcNR/3PcQVembWPc01ZZXGk
         NKygYntBh3zYUuOzxvGkybkUnj4qsyMrwaLITtqvX4AjcwTmnBZCMoW4mG41r+gSGFVs
         F5Mg==
X-Forwarded-Encrypted: i=1; AL+hErGNMtw0kQWLTUb5Dve66Tz5A49dhTx/twCkTPi7SuuFvMRBokB/oro1Iteq/E9frdJRHZuL384GYjvIootbuQ==@kernel.org
X-Gm-Message-State: AB4q+uELsysbyJ1fF2kplcT9xJN0gz8FHYzvTCOkpUj2EeLncTpZySpp
	9o242vtIyODD97LY/Yic0w6PHp8A3PhYsZAlT//AcdUtCgep5beyrZpKRyH14AbK2nSYu23R/Fx
	X6kNmTUCpVGRhlb3+Xk2MUTGBBkUfZz5+gn3P5KlUH/Q/xlygy+yr6431UDHD6tY=
X-Gm-Gg: AZFdTZfeUX1IC69Zqp99K7p3A+SlHA1sG4yF8lXLyp6uD5QwxZPGQz/TNHqgQpn66vt
	ev+6dQqTP0cIML3CBqZevdyPMDKqK9rUmxVgSu9jPfJX8ChoG+r46+ehqV3GECcbYP3kaJ5LBrB
	0RhJmO7chFbXNno9RWWqUOtyaHa3vBs2hLQqbnZ0VyuXbg2NH3bPqys+yCHQVmJJYcISZRQPR3K
	GidESYSCuc89ZzNQLU7ZK1WB7SJWrHYe9jG0jjyW1rJXilv7bS8Baggcpe7hVkfw2EbasMPcJ0g
	vCSEaoWoxuZTNuouT/ylnVv5uGFAFxcoBIa0DSnkmWZX0fJO8ICbsXSf6Ot9icRqiYSn0GkLRjf
	BrkA0hs7rlHow8WRzF0Bz4dt1ZgoPVjs3zWhXreLhxiATru+vWAhZEfh5GHHlFe6AY57t+MmZN4
	28Pb5sQoYJ63whdElmNwm3sYTBc15wOt7IZ01usXAt72skahbfkO44bru6tpwVdgeo0ISq6khV
X-Received: by 2002:a05:620a:3b0d:b0:94d:ae2d:8a59 with SMTP id af79cd13be357-94f126c97f7mr433100285a.67.1797545978999;
        Thu, 17 Dec 2026 14:19:38 -0800 (PST)
X-Received: by 2002:a05:620a:3b0d:b0:94d:ae2d:8a59 with SMTP id af79cd13be357-94f126c97f7mr433096685a.67.1797545978511;
        Thu, 17 Dec 2026 14:19:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272371sm2076628e87.6.2026.12.17.14.19.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:19:37 -0800 (PST)
Date: Fri, 18 Dec 2026 00:19:35 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Niranjan H Y <niranjan.hy@ti.com>
Cc: jwboyer@kernel.org, linux-firmware@kernel.org, 13916275206@139.com,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        sandeepk@ti.com, niranjan.hy@ti.co
Subject: Re: [PATCH v1] ASoC: tac5572: Add Firmware files for tac5572
Message-ID: <srjk77ug6o55mxqdzn4tnzcct2c5ubs4ll3vkaxeil6b2todqa@jgtzwyfkq2kl>
References: <20261216105711.5618-1-niranjan.hy@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216105711.5618-1-niranjan.hy@ti.com>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b245ffc cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=p0WdMEafAAAA:8
 a=sozttTNsAAAA:8 a=avWo7iuHtYDrM-lHXgMA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX0LbBVeC8GR6U
 mpplvY28V2yMm6ZtkWlnzm7HOE5ny4JDYh6PznQeRFjJWS3YotqkBrul3oX4+n3Bme0nW8cDpEE
 X9sTpsguFgnC4Ui0ynjy4WY5ztYhzOQ=
X-Proofpoint-ORIG-GUID: rW_tRw2UBpgbN8RzQ0137VeXlQK_rq2a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX6yoRW5CgZAwq
 zu+PI4tUSIH2m2/atZJLUxp+J8+YPZMqz6AZ3adz4zNuzZ6eAhdY0VdIkoGetyAjB45CwMZEW9a
 Elad1Ybf61KbYMsAE7TqF9HpfEQbXzZunDnaGU/r20wUU/YAsHs0lzFS2lyK0HJ3qtwVt32tgYf
 dIlxRElCAJj0gIVrnPdFhdq6d5uh2F1DQu4o5DwHz15DQ4LyPGR5jXDEzptwOhDkdTv5DxKj5PD
 PXTSoRTD050zXJ+Iaih1L1m4e3iYAmpspDqKLiZ6sKpb081cNTyO3oaG95xMUm9Mr1y1a3Ny5XB
 7uVrO1FkfMBjloWaVehUz8XejeALCC9R/PIjK/eDo6swIuFdns9gBEvvCuor8LGV9PImsrtCCrc
 uUv9KVm5Okrfgz9HTAlqwzqAutet5qIz5tP2Aj8YMlKwgknPMybAQT6cx3MsESvmglPAlsKIfdY
 OtV0XTGFdYPL37IQ5yQ==
X-Proofpoint-GUID: rW_tRw2UBpgbN8RzQ0137VeXlQK_rq2a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170088
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 04:27:10PM +0530, Niranjan H Y wrote:
> Add the firmware files for tac5572 device for Dell projects
> 
> Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
> ---

Thanks, merged and pushed out:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1463

-- 
With best wishes
Dmitry
