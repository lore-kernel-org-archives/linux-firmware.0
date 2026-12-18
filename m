Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47095606A32D
	for <linux-firmware@archiver.kernel.org>; Fri, 18 Dec 2026 14:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbDfr8K5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KulUftHl
Received: by smtp.kernel.org (Postfix)
	id 419CF1F000E4; Fri, 18 Dec 2026 14:09:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797602962;
	b=jhiX7hB8BnoK8REsh4jRfkrG2WH8nzu2EMvC5rGyyAY64LuvQqGILGfHioldtPgdo7af
	 khy658PQrFGg5n49l2o6EOtO3GK7BR/ER57eX9pfZdmCCNeWKLOmVvc/2DUHMY4YttQaz
	 +vhYtzg7PrF1oMGOLcyRIR+CrvFE/9RjN6k5o/7mMXI0ytb5brWF379aHz6JfrYb+A7Zb
	 omvFq8AUOWEUEmihLUwgOZkX9ZA04OalnHs0E5p0Hlu0zHQxQ4w/qHY9qqmr2J662oYBG
	 YD9VWakzOHAMhj6V1Tr9O4I+aPXo5JRaxlNP7VFh0ED6YA/Bqtf2YwJml+tDgIAgpeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797602962;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gglhBo7kURQnFpQezS8aFC904EJ//8fDReyw4Qm5FKs=;
	b=YUdmEHXbAGrG8EBJEsY2PDWEj8oXtpLLAuwpQI06SgJC3jj76q59cJNp/l52YzOAVNyb
	 S+4j6//reqv43t0lzHHxnvnyXaKked/eiepIz6DIemUpDoF8RcGLH/3nVvLiUokPkYiaU
	 IGXKeZeaBzRIbI0ryDZ2qacR5aBcU8zhrUD7gM71YW1gj+2d2zlT0UgDqxWg9M/D2K2j2
	 drs2mmfnJ6ZWiK49kEXYFsQmpiEt0ECnsYWsrPcKaBSk6gCg254KaIM0yBIa1v3XrUnB7
	 aThC3w9K//NQUfWdyqpVgJNx2nkgX4d8fXuUsOr7FL//v/oov+SMrsrPazpVd/IJPPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbDfr8K5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KulUftHl;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 835891F000DD
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 14:09:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbDfr8K5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KulUftHl
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 835891F000DD
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg1LH1084150
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 14:09:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=gglhBo7kURQnFpQezS8aFC90
	4EJ//8fDReyw4Qm5FKs=; b=KbDfr8K5SW0x/G7CK+s8MXaoYpgP9/6Sr6wM568F
	PhMcoj7TLVAPPprzW7rh0/4M4TcDYBG0LegniK3pvshaqRDP1esD3cHvvS3wlVfu
	8CaUHk3OzyJrXcP0qPrLP2SiZ5aImxe6jpbmbhD4YF+R0Z20lWV/vTJkXyYhzo6H
	tnDOTdSucTusB4UaKm9oOh2eeqTnnEaKVsHoBr9bOnG/DCUuJ3NlcOIW5XAkrT5U
	C95wJJ92/PZlydAd+7955vUCpnILinsQU1GURQ5RsIWmI0799NkV9R3WDKjdz7EV
	5oGTooyO21yws3Uo4Pgzx/z04Axmt8jHpV1X1sChEK9nrg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hc2mn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 14:09:20 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9806e283b0eso1264547241.3
        for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 06:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602960; x=1798207760; darn=kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gglhBo7kURQnFpQezS8aFC904EJ//8fDReyw4Qm5FKs=;
        b=KulUftHlWJVNxK1wQSNWu1en8aHuiCpNxUzrPv3Gd4AHmD0xdFfJqKIaLjvzoIqGIp
         5lRrCXTci9IYuq7btB7x+jdyKrYkniIJgqDEKASwU3euLtWuZGyM+dxUKW0+ZhGBthkv
         dnVnUgq7vl072/YdKLbZXN1k5+fP3Xf1Qios8YxjTtCRQbRn5XvGCzWHN3d//qIdM0g1
         9i3jMRr2dBNfy/oNQU47nRJcLVEVI2jHbFQtUKBoSxaR6f2ih1HLo99iLaD86ZTjEcT/
         Dvql+O9pl99VuTwJWnHuE7ahAt0U0IyB4FsORU3sp+AntQL4zyBIW9a7ASBCsZ621TCO
         qZ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602960; x=1798207760;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gglhBo7kURQnFpQezS8aFC904EJ//8fDReyw4Qm5FKs=;
        b=iZVnlTTn2sORf3a0QVbDoaA/6Iiq0evRRLOIoujXQifeKQ6KI+8B221AQgJHV809ry
         eyxvNHbiRhG/YGa9nKeYqADlJk8AJkCSY+cc5IATncaASfWmvDLuIj236w56CYjAIQIB
         2w6mLsssM1UwzXI7PGCizxY2pPymuzQTEpD3GTA9aTG+MWjLn0WCulwQks1x+KKyz0vY
         frMKIWOGwCtI/nOHi7HnYnAiyKRrH3gzDd4Jf/ckEDDmDQtqCd7XgcpL1mJ1B/F3q07D
         3b4DXxg/7bjsOJCZ7ezlmKHFOcYR5YwEJeqqIeP32U/xmg1Rki726Ki0kOVLmbScktic
         gtmg==
X-Gm-Message-State: AB4q+uGaK306RudEJ4HMHMEgKqqrQk2zZfrHhdJEDUv3lyLdg4iO4NHG
	TC7MD759Mg3ZQmTRhfaNVVmb44g5RXr6Il0PdryOvJKPRv8n7apZjZtZHm1g15+OeCLj2g3vHeA
	hmGJdDFNOukgB5lh+NdQN20+v2E4QCl0Pdn0hIUGsnJzrt3u7MzU1eGWlZxfV8kU=
X-Gm-Gg: AZFdTZewbV02EFiP2Rlvd7kIRiTT6Z8YowF9hMKuFmGROOttHN8YInAYtwjn4nD3k0u
	LuQdTSHxA3MBKgWFDPQlH6bQtyuVadUmDgw4kIuW/dZdVpVIC+6Q7D2KBBKlJinoibJscJiwhZj
	JnkbedXr/WYB9jvbbfwPhUfsqJCmwcHR2LksRTBeoByeYPrRAdTB0qPTz35lc3Are6881/Zc9PV
	4dvM9rFk2FLL3KtqKVQmwAd9RMDRH1ETm40NlxnqktA+0+VISNAYkqdZlFi6Dhq8RqK9S0RKkhP
	2Hjz6cghb457LHXR6l55EwRDoOtn5e1X+0Bm+XhzGzjJDyLzm6ejftnlmUJwwbUC42L6ZFaXnQM
	IM9ofEr61cX9DDSlj0L2toeWbZgNXksoCaKRO9A5BrUY/edKGUTotgHc/arMOZfQYtl6N1oQ4YI
	7ntSOX+s+V3nu40hpKYyDGKtY4xdO7r8DDIOAEgvFLJGs8YFLUBfb3brVgGD8+tg/MCb/EPnxS
X-Received: by 2002:a05:6102:370f:b0:7bc:dd88:add with SMTP id ada2fe7eead31-7dd6c1f7f6emr2677592137.14.1797602959618;
        Fri, 18 Dec 2026 06:09:19 -0800 (PST)
X-Received: by 2002:a05:6102:370f:b0:7bc:dd88:add with SMTP id ada2fe7eead31-7dd6c1f7f6emr2677501137.14.1797602958967;
        Fri, 18 Dec 2026 06:09:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9d8bd80a4sm20371421fa.0.2026.12.18.06.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:09:17 -0800 (PST)
Date: Fri, 18 Dec 2026 16:09:15 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Craig Northway <craig.northway@oss.qualcomm.com>
Cc: linux-firmware@kernel.org, nbobba@qti.qualcomm.com
Subject: Re: [PATCH v2 1/1] qcom: Relicense Maili firmware under
 LICENSE.qcom-3
Message-ID: <h2wzdiuwzz5p3j6gk5mctlrxhi3orgjjant4hza5orxxqw7k3p@tjlglpcr6yr4>
References: <20261218034530.38799-1-craig.northway@oss.qualcomm.com>
 <20261218041000.79241-1-craig.northway@oss.qualcomm.com>
 <20261218041000.79241-2-craig.northway@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218041000.79241-2-craig.northway@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXxzjc5dENVbqX
 al+8VqAUuikPMm0gD1PpUQLMBjEJ/zSF3gowbA9iAUVg2NWn7s2+xmr8ZSHO+7ntZMjaY32P05a
 5ZACTTk4ys3Kg2jzgTXVKP3PLj/Ym8RF5pxbbhXvmVyhsZOrLe7+4IvSn+iZ2qkBEofnNy9xOu3
 DNQGIAwJKRFxiRnvhSo2N1Jhkw2xexPtr3y6cjP4wwrWWtGfuxpj2mpuSn2srFarkoUW9AmjiFq
 PFbJMkmEyidBIQa2/Wq3DC1bjPL1McBJu9kRbG2cvtcliDcfVdp7PCS/0uXqe0o6rNtyy2xZpMu
 yWYmecsxfn8Mh30xs7vyaYwt7DD1WJpAbPOycrKiVsF/CnF5os0ZFBdEpz7WEKCO9XMBbDRRMDH
 8nOz51IN4w/6IVzyL7fsbiNPtB6rxbt/qq1Vgq1RHBuL6DXfGpj1fZnK4zeIrxBvabnp1J4WNjR
 eK2nx7LveLTGqRB+Miw==
X-Proofpoint-ORIG-GUID: c3FZP6kKVHEXMyeh_LBAM-qjp3Xko019
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b253e90 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=2blHx9Kao1KzisnR7XAA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX91wbePZE3V/k
 9T7m8nVXpMYXiEWWdFgdB/TcbbppgLYgjxelf/QjPKKmIMWi6c6HJQ1xL3iCEW0PmwrAZW/g/cu
 C94chNQSf4pOgF0aOlMH462FxIywnQU=
X-Proofpoint-GUID: c3FZP6kKVHEXMyeh_LBAM-qjp3Xko019
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 02:10:00PM +1000, Craig Northway wrote:
> Relicense the two Maili ADSP firmware files under the new
> LICENSE.qcom-3 terms. No firmware payload is modified.
> 
> Validation:
> make check passed.
> 
> Signed-off-by: Craig Northway <craig.northway@oss.qualcomm.com>
> ---
>  WHENCE | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Thanks, merged and pushed out:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1472


-- 
With best wishes
Dmitry
