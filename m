Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565BA606A31A
	for <linux-firmware@archiver.kernel.org>; Mon, 23 Nov 2026 17:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9FR0mEE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W8RLD2YL
Received: by smtp.kernel.org (Postfix)
	id 122071F000D0; Mon, 23 Nov 2026 17:33:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1795455211;
	b=RjGsL/Tv8pQULuPJnrGskDHN3h0lWgoOcYQzOADhKiblQHRzDWNEjfV7BzodZgFzzE2c
	 zv0Fm28M07E5zZJlYpj5XAKHQNpU7LnG5S9e/cS9ALqFgBPAKKMwnvrxEedKKBHxhbXUH
	 Wr7EhCOf1uU9SsTdYGkRvzp5QlVBsrz3QrROuo0b59pRKgxf7d2bTC8VzpOg4qb+4gVBZ
	 kX73MHeJgUtBd3ST798fiL3Dp4DnD32mxUqjsEMDAP5NuNRo//Q+OOljtfX3n4lKKSVB2
	 +dUixL4ICm8iVkz7wI/fuW8Q7a09OKXE05lKzWbuOwoWioWag/DqoYZHEYI1PwhiBvg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795455211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eOU8Q5X3IIhKikVqtEmcVeFTJA9trhyxazcbNxxkOjQ=;
	b=a/FNqbkHb1Fuw5Wnkdl5ChNpA8N2w7Nxns2hKKt3PwQyAUfAex53wie/+akd/X+ku0p3
	 gM3xtLAB9GOcTEM3Ry2G1ITx6cibBTn4uXi1aKdCADX5gXs01hbn3duhmRCWncmXTztX8
	 J7F9xsMy88dOVpLhtBwa9jj/kdPo8ChmVsR3JXIDtChd5CWED4j2L77CaRje072hGpC6P
	 N400m8a3aYH+vGk0sDxOoc9/krmxTwG5dqH3yLm/xqTo0aGuZE5O5qaTKwRCMGvDuzxKN
	 RoNvsF2zV1aF+iOcILcfkOwI3ZBbnSOWZ+D4CUWQBKzkcpxgraklnqw8SGxwRLyPfxA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9FR0mEE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W8RLD2YL;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B50C1F000C0
	for <linux-firmware@kernel.org>; Mon, 23 Nov 2026 17:33:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9FR0mEE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W8RLD2YL
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 8B50C1F000C0
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ANGH9jK1094020
	for <linux-firmware@kernel.org>; Mon, 23 Nov 2026 17:33:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eOU8Q5X3IIhKikVqtEmcVeFT
	JA9trhyxazcbNxxkOjQ=; b=e9FR0mEEqpNzxWegSEI6iCpm0+ez0lswgmMi/9gh
	Zz1PJSeIundCaqkgXVP+XpJbyZhc/hzK1DZEt0uQ+R14BsyJOUOrp+WUimCnVEzO
	WUbT8KoXV+uqoPsm2F84Zb8ODoDwQkOfH17AWUFcqx5PuFj8jMq1JDbr3FduH0sD
	tqBzDFpB2cpXbfVjCTu3yZNlIARc+GrJf3Jm51xBhVYHMUp9wfSVDnFLX3VBeKLY
	+uCyAhS4lLPu+j9Fmp1zEn7cKJGPgWQFhZ+1yv+aOhaj8JhG3oeC4cQRvAfrPUnu
	cfRcaL1vxkfHVVyLi1X9HiJBWjsxkYs69e6oOwq3fNDstA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j4ma0sj8v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Mon, 23 Nov 2026 17:33:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3ae19907a31so3390335a91.0
        for <linux-firmware@kernel.org>; Mon, 23 Nov 2026 09:33:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795455200; cv=none;
        d=google.com; s=arc-20260327;
        b=X48zrF9gIUK0fZTkzxzszUirI9Mf+hGULIgWmsWfNXMgoW2oVzzHOgY52HrKJGs7mZ
         o/34A4nUF6mfEaQS1mGYlUjK4je/+Cdh3vup50fU4kJBZlcy7eungbFEjZ4mGU0nsWVM
         Gi/gGl1f0NgDUFab+PeX96bzV5Y4K9lGB61rG3kz6Hg3eAuPMoCa2k/tVt3hK9uEL61Y
         2oj9GJsNYUWvKJIyk8ZEBKxeqA7LmM4gDPTZWCb9nPf9GCkVTziAct6y64X+psU9iQiV
         EDAMk4c3PwuOinF0LA+PaLNEhlr7dJj/ohYgaupGMht48I/QzWvWqk9yyi3cbSXZNbKM
         MTpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=eOU8Q5X3IIhKikVqtEmcVeFTJA9trhyxazcbNxxkOjQ=;
        fh=mTuHEZJtwd36s0MeY5WPDZEtVWpvoyeasJZp8A2xdyk=;
        b=Quk7mPbJ/zU+INGZMIgjRtFcMLnBjRo/9YtzpxElteACdwCGUwaogaE8hI8/5cfHcz
         0YDyUh7BJcVLySut5Jrfn1g7EKmlJHoMqGc22EUfWTqHLXF/TzK+ySWA4sVEy2vrKFSc
         HP7U95c1zEJBbosaPc3Xf8uam9u7shHQ21uXehFmfDYzN2GlqeWVNyNHFdvUwmdK15HB
         Zy2+v2Ghky8gSL59qAMKeuZYNoef9d3xSe5dVtJvWUixRomy4LaxameBK+Z9UySiHDKr
         KKLZKPk+6QEth5EaA3z8amg7Q1k/7pp1drmYf/d15a0qJ9+qnRMZPTidGrOqfugMMEq1
         hB8w==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795455200; x=1796060000; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOU8Q5X3IIhKikVqtEmcVeFTJA9trhyxazcbNxxkOjQ=;
        b=W8RLD2YLKL0UtmqMQ6DFjQ2NH/OEPftTLQITz2sJ+UF9Qsd9WP50EtzIhvzaQ6Vq34
         iodYb3avW2gO5KV7uVYBYns3aZ0Lg3OoQceaXyrc+etfu7xKiiatR+/Pxhm5xNaN8r9t
         bTfr5RcJQP/PkX12rcCqyfyToJp/R9XmyhIYfobkOGg3QnO0j8uRJ/Cz24rgqcET9KeK
         sjQbhJNIwvEgLk8XbQKTY0Ck+IOj32Yvq/iF8f/YA8wJCrYbh1cqnkVgP70gAgO911HV
         t2BKGMeH5WZ+TtPxUGnttpI85eWLgzZPwRmEN9N3vbvpmnM8MJeOKYDfzedKzcWi9MBY
         kIBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795455200; x=1796060000;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eOU8Q5X3IIhKikVqtEmcVeFTJA9trhyxazcbNxxkOjQ=;
        b=TXjB7CwkD420yK97pN4RIqV0iF5EjDYdFlSudlt8J723wi008YGDSV9o6ebG99I+3o
         kgFL/zSbFoamwW7Wy5Dg4pFhbbBH2aafQo2IpGWBTJiK+IoJg1J6oPSU0EH3XiGJZTwA
         WKcTBFsWRmA06bjgdcchF/nx6S+e9YH41QeKK8iDR+N9lU2wyw57uNEA1fDBuWKypOWH
         CudkRQ2ml8rWD2WpKo3XiW3A8g2VM9nFzJos83Bu3IMz4ekaSljL+frViNgDm+268FgM
         owqU0dsWj7YTlfvgFHsOitHqp9Erb0cQQaGj/WdvGQTrpZTzt578+WkF6VFvOefwVs1G
         SHFA==
X-Gm-Message-State: APuU4Z+gGqVqShXY8JnUyx9eivMgUcDzEy+sbTNin7c7652OyMhUS1Db
	C/bYg4IUvLn/qDp18wigvoX9jKL4XWNLt4JWJ2SjtMQwq90sDeTHotC4Y+wNAqfIla3sbn2u29L
	pVJZXJV2iu69vdCuhrUFQm9GmEQv+A78cnp3CcxXqiF/FyFges9ZrtezxclEHnyGLv825Y0r1jM
	aQ6SLR0+4n0voVFFUzqZ7CBk2bSUIiUrXWSDZJwQ==
X-Gm-Gg: AZFdTZc7CCpaE9qxzdvABj2FN8/ZOppbblYCMHbiPHGFwpdoHsxbuss9BEjkDjqHW0H
	BTp1eOxP1h8KBuYjMjXR03th2Cw2Z4ylCO1UOMjaSaf3OAV5v5+h3aygaWeHL9eGvSLceDp6n9s
	yy+vby9cxvplEwsEQn8qRKekIMgfCtWt7AhtM0omImA1Ey+BAa9TH48dDQgAOQNgD56QbA1Ks=
X-Received: by 2002:a17:90b:5289:b0:3b0:9bfa:72ac with SMTP id 98e67ed59e1d1-3b41c908147mr8338172a91.21.1795455199870;
        Mon, 23 Nov 2026 09:33:19 -0800 (PST)
X-Received: by 2002:a17:90b:5289:b0:3b0:9bfa:72ac with SMTP id
 98e67ed59e1d1-3b41c908147mr8338157a91.21.1795455199316; Mon, 23 Nov 2026
 09:33:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <a7150324-0e16-4bfe-9df9-7b5bb3a46a53@oss.qualcomm.com>
In-Reply-To: <a7150324-0e16-4bfe-9df9-7b5bb3a46a53@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Mon, 23 Nov 2026 19:33:07 +0200
X-Gm-Features: Aa3M54rR3HGCz4V7qS8CIm90V3vYoGN3OKKLYjH6S2jVfJeGSECmkvzfC1Yp_So
Message-ID: <CAO9ioeXCXUtEbDxxxumxykZ2isKRxRAfvi1UoswZ+2Xu+My_MA@mail.gmail.com>
Subject: Re: qcom: update CDSP firmware for shikra platform
To: Saddam Patan <saddam.patan@oss.qualcomm.com>
Cc: linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: xm3WbMs699xGyufEoqgtG2xWX_dTHdPU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTIzMDA2OSBTYWx0ZWRfX0jna5r0OfdeL
 rWzZFXsjZ7vE/ynFs9D7RMibeTgpfOJrY/UGLnoClmRIDlE2/18FDyQt5rqyNGUP72RU/BLegiC
 z7gmb5oLT4zi/9TVuwDHgIX57EsAEl8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTIzMDA2OSBTYWx0ZWRfX6lCpKzJRlFdj
 r703pfykaLgZAcupVAc4Tr1Rpya6XqAaESP9evj6VDnH+4UqEtdn+eG8mxFaUo8evP5hqA1pPFk
 rySOUa1MXSSg2e3JO4GyTTNZttLSIvVQIuatDv6dZT/diCb4OSKY+7vCsuAKl5S4UgLmbLvD17y
 XtiHNHR6rWhp6xK9ULyhom91i6nTxJIThTDXvwyegTWb0EcaGwSE+UQgsk4pHiRVPkyunCrX1ze
 e9TIIbUG4bh6tZVeh0Pfg4oj9PJnLXcTTnuEaikJlQamV7W3ojgIb6blJcb5jjys6SaFV5ZxMDB
 4jhU6LY94kJlyvE4dBU72gHLH5V90OthMMdHq2gD6IvbJRl7OdbbbQWhGTMHLusqSSFi5IqUgUE
 FIsanBC0oBaul8XzLYkXsCL0FODa4AyicGkk25qXwuM4X0B5rqIuiOqoaHTJ+WsOprlJbmtG+HH
 1k+NOwZG8UGYVdQ1/Sg==
X-Authority-Analysis: v=2.4 cv=Yr+a1IYX c=1 sm=1 tr=0 ts=6b0478e0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=qC_FGOx9AAAA:8 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8
 a=UfH34tM9bFWtBtV9aPIA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-ORIG-GUID: xm3WbMs699xGyufEoqgtG2xWX_dTHdPU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-23_04,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0 suspectscore=0
 clxscore=1015 phishscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611230069
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 at 20:03, Saddam Patan
<saddam.patan@oss.qualcomm.com> wrote:
>
> The following changes since commit 73e8acec66b0a91513e0699567b7854f4161d8b5:
>
>    Merge branch 'intel/dmc/xe3p_lpd/2.44' into 'main' (2026-11-19
> 14:57:33 +0000)
>
> are available in the Git repository at:
>
>    https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git
> dsp-fw-shikracdsp
>
> for you to fetch changes up to 0f88dd8f1ba46c70c8e1ac7b7ef890119fa67ab2:
>
>    qcom: update CDSP firmware for shikra platform (2026-11-20 23:21:10
> +0530)

Thanks, set to automerge at
https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1392

Please provide corresponding Hexagon DSP binaries too.


-- 
With best wishes
Dmitry
