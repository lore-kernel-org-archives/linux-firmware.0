Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231AE606A31A
	for <linux-firmware@archiver.kernel.org>; Thu, 10 Dec 2026 12:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lprax5Cu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7GxF7j+
Received: by smtp.kernel.org (Postfix)
	id 1DBA11F0092B; Thu, 10 Dec 2026 12:17:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796905073;
	b=gGqJCeblwnmYeu9BzopTkNvkBEkO1c+NHIf1gLRasvVgxCgb3ykQ0cEupIlnquM7dxiL
	 Ishoi3ocxa8G8F4dM/w8n6asaTp5tBRy1JEZZ6Pz7pBWAkFuUs9OatgPkEO3Ga9c/lRT0
	 qaJbivYurD1lvgVgYoa8DeUcBAE3/XiOsWggsoi5s7040/aXekeJh4PmMUupsGGfWUFMV
	 cc0xAObQ73RBBT+ZOG7fSnjwtv9dXnIqAQG5YESOQtmJjElFGZf0Rx/8u2OdxYQESU765
	 5/n5o2G9Aj6JcLzsPchhI9gjK7JUJLZLGbj5iNEBfE2yCeqsx/HwMU737MhUasL90PA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796905073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/M+IB9AJKxqnJwq6xHiEXRxgE28+VwDrWLYFTSVmyw0=;
	b=TL3AGZKN2ivME6BFAFoTwcnPhvpdxJWMT5VoJsiMkIw/nUrQVVIe8l962Z4mPaJCkhfb
	 6/S5KiAaxkCpJUgWqpu1tB/sJXqc+dZAyFIpCrWJzO/SRpf9NFcGKrjv6VxYxrADT6QKX
	 Fob9WKvme/A0Ey0K4J1733Qp7iktSW1wsjiltfryYDa/SLthX6KUhFasMuvbBeiyUj9Oo
	 yPPZi57fvkJI5DAmnHdi6xbBCDpva38tORsR0NFv8MsrUHYidq7woY/gItiOSq53TH65l
	 rPCzOYFFhB53/z3wZY3fBSI416ruE6ys7MhQF46+WdraQArmCtWWTaNga6B72tC5KpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lprax5Cu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7GxF7j+;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 753B41F00936
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 12:17:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lprax5Cu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7GxF7j+
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 753B41F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6o68b2749067
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 12:17:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=/M+IB9AJKxqnJwq6xHiEXRxg
	E28+VwDrWLYFTSVmyw0=; b=Lprax5CuU8+IVSgjwAca/uYprPAxj/2h0QQsvZNC
	ymePbrtPVZzLJDaAiarFaA9Die37z6BbXhL7qdJvg4L+ivjgU12lqBsx/kDrA7Bo
	HEzhiyqC2bSeaCzCp1D0wvmdw0ALZkAHv1q82YSlLsAOVJq+PZG+nQJ5MZTWYGto
	aETVoFDwTAocav8IPZSi0NAbpvHOR2FQUPH+43TNLB/NtOjoQ+vVFfzI0YWdDIZB
	7LKYXs6n9SA4HhCjNnOTAchSIaxTl/CeKKYVDdpSLVGbXmHluW029OtmpUSFeNTE
	kz33Yo8Fo+Hn5VPdAHR1OPF/Hu3318MsUAQE0vctgqtykQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bc4fy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 12:17:51 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e498d47efso10469551cf.0
        for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 04:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905071; x=1797509871; darn=kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/M+IB9AJKxqnJwq6xHiEXRxgE28+VwDrWLYFTSVmyw0=;
        b=K7GxF7j+F+VVbBx0UAiZNUo0ZcLH0xy3YpezSXq19qN8RmZbefbB0iuDF9qieSFZ97
         V/H0z4iDXbcjg6g8bwf6aFmcVcRd9pql+xlcqmRrKCWsnP+3b4wO3KyL3yjCwfothZAq
         9lPCpsPyYxPy1TEzolf2FHfYWgAnnxgy1A24jRX/ec9yfIt8+AkImampthwH3og9a8WS
         lG64pjJy2D4oE+EX5MKAH/y0TAPvRT9Y5PUA3cCg8Vi0Mx45ezMckgtSS4jInQNFxrWu
         5QNR7vrjm+SJkbcPrbakUS5RuJ5VjnXEpKZs9n7tu+OMyUihz4hV1x9Y6NmAIkZ8k5Z4
         yGYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905071; x=1797509871;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/M+IB9AJKxqnJwq6xHiEXRxgE28+VwDrWLYFTSVmyw0=;
        b=TqkD1o+5B0jAdTpL/ZNyPhfdmyJ1Xov0fOB73YoxM4wMrMh4PmWPOqoIi3E+JvsPqv
         fyFyoJkI/3Qt7FzNMZGEqbv6ep2W+ILHjEbv5PVyu3vpdkEHfm9m5R0gdyPqDF88gqYO
         ZbgBpE/ZwR7r4c/4xI7uKNX4ijuDQxxzrID5JJfEL2Bq2+9vNqpnj/DrBFbAXFzysTHS
         7jfrnrTQ5uNfDL93GxNWy5dH6SpNC4za98Hs86xdaLEsUrOxCA/QgamXL3YH93I0ndzt
         oPFAIb98d1Cmy2WSHLKP/P89uxf9hFYhel7RDaldrwTY9fGOeP18F02OVkwgB6xhd348
         s2JA==
X-Gm-Message-State: APuU4Z+/316fQCSrF7d/YCzOBO/oTRihOzBvBubFlaZc4bDTME2T7Qn/
	K8JjMKPE0Y2NfPgSSMoHzd3wEx+s14OsBKuOcq6HboUrv1BcR4HMp23tKEpNPiJMvczjTBbdvkt
	A2FE2TJcMTKAtWMcZpug2H/Ivy0yPhBoN2sLOoYCF86bwZ5dutZVTXOZR5foxX+E=
X-Gm-Gg: AZFdTZd80iFCFpMjl3Uxdxt+DManec6vrVaLn25r90/RzC4wfdHGnCZTUMKJgYjSyci
	JCkKgtGYsxMj9bRjSWJnZ1kdiK5ssbiqr037PFLcmtBgV1R8oeIMnRqUs0ROPAermHExTcapnd7
	YLuYhvRkDvaQ+Ou9Cxkt1zHhHWf3ZhzUn8czJOM2X+BlLRR34RxOZDkWEHEFHjAvhZ1q5OYTgpS
	nWpsvCczQJYTthjot+yKhbz3wzLRLDv5e2Rel3uPHPnIdaWXFiYVPgHZLaKIm9KErtscWUFb0j3
	XytP7CvqhMjzXxgskPNQSUiJ8QS/CGmwNI0xsTeI1di+HEppKPpukNbW51fSwisoBxfW6oJlkuT
	5/hpAjYL8G0HNNbY2FIgekX5RsiLHXccZtcMGfmk1I+ioMfHZiY/EEK7ZGp1xYj0/AQEnQdvgfG
	kqz4nrGDbGffvJKCxq31i3NdEyPZuu7+Bbq0e7ChT1hJuL1p7JFwCaGoM4qHMSkg==
X-Received: by 2002:a05:622a:1ba1:b0:55d:3721:873c with SMTP id d75a77b69052e-55e7da312demr80005111cf.34.1796905070527;
        Thu, 10 Dec 2026 04:17:50 -0800 (PST)
X-Received: by 2002:a05:622a:1ba1:b0:55d:3721:873c with SMTP id d75a77b69052e-55e7da312demr80004781cf.34.1796905070080;
        Thu, 10 Dec 2026 04:17:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045743accsm10537651fa.5.2026.12.10.04.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:17:48 -0800 (PST)
Date: Thu, 10 Dec 2026 14:17:46 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-firmware@kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] qcom: add audioreach tplg for Lenovo Legion Y700 Gen4
 (TB322FC)
Message-ID: <ati2wpebhaxwo3p3a7gwmhyflj62oblhalcqc3wtqr5unq3vru@m5ydtynk7ihh>
References: <20261209015542.2776979-1-xiaqinghuan@mail.ustc.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209015542.2776979-1-xiaqinghuan@mail.ustc.edu.cn>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfXzXdwzLQPcGnI
 HHNVMwAcQiwK8TFmw1DZRX8rpiZ3C0h9jFQr5MQIvJaftcODj4S99doz/Nbi22zI70PI4hp2eEz
 HstRl3erZfOtxiuelq2LsowMOqw9C4U=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a986f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=5vAMTJ-ci9Z6ynacDPsA:9
 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: UjskI8qSgDAXrHcgMdu6vO_l0g5A2Ttl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX21VhLJaCJ5a6
 Tk8X4hhKHE9REJB8mnXxiRmjYqVpf8yrnaMz5YBGfXCsodYFDQ2qFc2kaQCFlB9pkT0cmkteQYF
 ARM+PwLRjlqUQmaaz7qssKNHADzjwh3aMi6E5GKA3RLpOs3lX59GlZFFfFI/EBg+N7tV3b28Fme
 2mWMsarJay0m+L7HPYems/BrxTlLOrz44rJr9fW9J2q/Iy82YWy6P1cI9aYTlI0wRthK9NnCbK1
 Gg9tL5lh3VDbcfgB/zaIGI2qunxu0dFQmfwwwJcKc+W0yibK91cSRieZio1ME3HAm16gtAW0ASL
 oUbarn9PrVK3XHuxg9NxSXZY+7oKtDKqIVGzXtklXzPzwEVrvNmsBhrqBFUJaabobrfT1vZ2wjC
 S0L8bPHnibhaiLNdHZ/AQyE0RCm5dd10FfRs3IWFQjQG0PY8LlpjRgzYlkLxcune8hr8zf80K8y
 KzJKofIs2KL9Gf11R1Q==
X-Proofpoint-ORIG-GUID: UjskI8qSgDAXrHcgMdu6vO_l0g5A2Ttl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100048
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 09:55:42AM +0800, Qianhui Xu wrote:
> Built from linux-msm/audioreach-topology at
> 993a17dcb672357998a463a73f120064d6c74f4f, the last upstream commit
> that reproduces this binary byte for byte with m4 + alsatplg.

Please submit the pull request to the audioreach-topology itself,
otherwise this topology file can get out-of-sync very easy. Maintainers
of that repo will provide an update to the linux-firmware on the next
release.


-- 
With best wishes
Dmitry
