Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67556606A31E
	for <linux-firmware@archiver.kernel.org>; Mon, 23 Nov 2026 17:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HGrCRE8c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hPBUQqha
Received: by smtp.kernel.org (Postfix)
	id 07E611F000D1; Mon, 23 Nov 2026 17:32:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=fail smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=fail;
	t=1795455150;
	b=k8//FQOOlPzI4AHq43KPh307Zmz76IctZKBnDT4eOjKz7nfDz8wHRxSAepAXxFUxNM7U
	 PxuyWB67iQ2xnvJAgm83BjpiKO8GXK3WYtAKIOFv+1xP3B3cXEdmlqvZ0OQyDEGChrhMQ
	 kgFNKyLS5COAYbjyUVWEegyjUc7tPgEnIULu1RfXdNGsUBCyvHMZEB6/nyguFL67bHzSn
	 WnURmNVCMW1j+nVqJ47CTSdFDFA8OXwNUNpVmvCr9vNQH4ceIiwZaaLXFo+KWg+CvtCSL
	 yp8BhZpCGWR4yKNXz9f8lcuXM2PRDkXu9KTWxm8p7yXqQwEZBevJDUN/XT0TEhkCzYw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795455150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NbvGK480+tfNgTVgUGxtSyW+tTxOH5WpnSFEiXzLy60=;
	b=0s/VDBD05YgzxK5/GrMdPAKynWYurmBea5W9QcRUhUbvEKQFwBjn5ktN9zmZmNtJQKov
	 NxSwwQ8+LfxkhRjutOARC6ZSgykLF3eEJk+7eLLa7NBCCgPcN0lpPrx8JVxKyfZh8RgjB
	 n71a1Cb4OZldFaCfJM8heUBa099c5TVVFq9RXa6VvhYqDj1ShQ/z8zZpjRfe7HdGcIpCt
	 X4asK4JO6jude3DgaMGrSePa4at+pSwGiRJ1d/NNgcPLkyz8JF7vMa6LDNHJbfUBAWGCv
	 4QksZJPgUb4Ndgk0V9CWh/4ln/J8YmrgPVbdPs0hXldZIRJpC0p7dOAHcA/xHT4i8wA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HGrCRE8c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hPBUQqha;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=fail smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1FFE1F000CF
	for <linux-firmware@kernel.org>; Mon, 23 Nov 2026 17:32:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HGrCRE8c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hPBUQqha
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B1FFE1F000CF
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ANGGqft1861538
	for <linux-firmware@kernel.org>; Mon, 23 Nov 2026 17:32:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=NbvGK480+tfNgTVgUGxtSyW+
	tTxOH5WpnSFEiXzLy60=; b=HGrCRE8coxwYWaBMeEkolRKxAXtGM6sw/toYMV30
	TGFaLc7jDy1aE78L3wsSphGEo7rvd6EmatYMZ3i2uKM+94MEaZmdWS9sMAriOBRk
	1qTu9tPw+2mJUkRcoUOHXWXhWbydW/gi28+lIOaWnjba4Qqdny/axfAohKP6Sn3E
	3iR9Z2+Er9wCap9/eTU1C2/Oi10v4fh4u4xWivu/4XTvFJsP4eaQp2YgBuUx7/Fx
	a+vlIilG2BDgRfheYTWXqH8/L3/n9QAHhUCtx+unBykWnnAj12jIJJyFbzpz7mgC
	4shJo1IoSeSbllQu55WQgNsmt1qiSih4+d8UxBnFvKQ8oA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j4g9a2jye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Mon, 23 Nov 2026 17:32:10 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so2549072a91.3
        for <linux-firmware@kernel.org>; Mon, 23 Nov 2026 09:32:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795455130; cv=none;
        d=google.com; s=arc-20260327;
        b=rFEefSWSvNWm34YDkBu0Rc56xdZiBPiuB6MT4UqzEDBHWr2CDN8kEbkzV0nErHH4pU
         v0gnSGMAAokY9iRIXr4q6J1qBlkqXUzsYbFXhxIonqNgymG8gPgL6hGKyc0u2aml53El
         QWAp2US6ihWDdl0FhfxBFh/fpGneQ6vCanHFw3oVIGKsMpcWA9Y9AZUoXyZmO4yMubln
         PGwKgCxNMc3uPN+9Vv62O2GvdoGZ02J1ikdeIINtf0mVq/XE5YSmsKFEUCWuNRMjNmIz
         EUly4qRCXh6glhAHmmlgCApwHfV9JMY8Dc0ENT0Wov30OT/bBkYXIiBjoODfaim5p9ZP
         p3bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NbvGK480+tfNgTVgUGxtSyW+tTxOH5WpnSFEiXzLy60=;
        fh=MschZYAyZ7CiUNUusO/ConzKA2PYk0hNpk7/+TYmrwI=;
        b=j/KCQ0Hfrc70ZUNhxm2ODi6ujEOuBvI5hyPYbC2dswW45lSNlqgjGyr2ZFEBRP1SF8
         VgKycfjSwEP4kDw3KUWZEu5HP2Rnsch7dc3fz1iTXMoEoJx4+NjcxfxCDs4OK5aDnr6T
         u8l/arwmMER1Jhi6lxQDk3BeX6vAYoiFjCJ6qC0fgxX+45M81ja6byW4owrnYG3P8Pnw
         8/l9raToFkQNo0dJ3Sw5MP47IFsrzKOahjV4On9HgsljGXoTa2uwLXxhugIU1ap5LGON
         xLb1WKoFu27IvwP0zoQVvnKAGkwdo0xstBn07rQMxBI3ss+++c2QP+RU4uHu+IRKkQfN
         UPDg==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795455130; x=1796059930; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NbvGK480+tfNgTVgUGxtSyW+tTxOH5WpnSFEiXzLy60=;
        b=hPBUQqhaX2WpIhWBQ2WtwuYEEyfNOnZ+8rVGyGsjmwNNxDclmLmBnUyMT3YL73tNOg
         fymiozvtx/GRu2vOHTm8teTwNzuGtT4ThHzuahWzh/mtcw3Ia3g2P5NjKNj/K87tk33B
         FoIxUbkcIxEHd9JiegfxwW4taoHopazMKlfVvwdhuihNK/lX0vULOVYZ8+Lt53p3V+zF
         i7TYTG7BGgyTFuEzw9NvMjN3cpydLxofgNZ6vXc+og5amFbdJg0ALKzU7ib8+RgqXmHr
         K9f0/j6KAmSLdUig8ErvLVrZcmXTio+8/flDHoB+VELKk3Hptn496kfTIq5l5qGdCmE/
         9zSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795455130; x=1796059930;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NbvGK480+tfNgTVgUGxtSyW+tTxOH5WpnSFEiXzLy60=;
        b=uBZ44E8l86RjQJXAsp5F6YA7JN9e9Y/0Lyza1AHepMYGRbFXILwIGqmo/SLWUeM7cj
         KSKGI7iFH3PH7WM64Ol2gbG53vsrIYuXIiALXOzLUpOEJmNx//I+uk5qMo1ozpiMR2dH
         bI/knmHANpi09nbjjevZ+BpxUDI84VWDjg16qw9MV5iADfI32oUEUw45m/R3pIqKVICt
         6mqrWnxLTeH1JxN2YUwmq6pzBRrOe5Ez3vh3FLdAltlw4L5BxbsQjSAKEcRfiNwT9USv
         s3GRw90PUE30RQGzxXqNYJf6PTilj793LySBknQ1lufGm36hCeSZZgtyzHu9pfX1q+3w
         96MQ==
X-Gm-Message-State: APuU4Z+ap/Q8XXRuVcpJixdXUq7bUNBEBOeFNuZSMCHuogZYb8NlnX81
	08SDiFo0NTb8NSJ6zpWIv6fIzkPlX7WJgD5jnex9EhbJNqP9ncNdFFjRWfgg10A9YukxpQ2d8D6
	ZiPgFWt006XBBUNfKKnKIJmUArCnzSiqa4zlMoOuBhYWVUUjkG0ti7TsTjJAMZWQTyA7oY7tCls
	tYbkcJS/x9R0PFf3vkcU05XF1AHcZ17HzARcLyYQ==
X-Gm-Gg: AZFdTZd+PxbbVD5F9Xk3ZRLFltRcQy7Ougs+iTGgLpC4NvFSKrahhXqNNtVN/rfuruv
	YyQzpHksgY1k9osoIsM0a8OckGGw2BWSeVLvwioB3LBARgcjZCpK3Afvj3VNI6ojyoDzrZScgss
	PGDqYHYR9gX5gFKminSD7bZOPS/59O83ySYtUCsaCXrTzUE3O4HuMYy1q3P9BpMMGSzO1pbNU=
X-Received: by 2002:a17:90b:5350:b0:3a4:b0a1:c7ed with SMTP id 98e67ed59e1d1-3b41c98bcf9mr9713461a91.13.1795455129706;
        Mon, 23 Nov 2026 09:32:09 -0800 (PST)
X-Received: by 2002:a17:90b:5350:b0:3a4:b0a1:c7ed with SMTP id
 98e67ed59e1d1-3b41c98bcf9mr9713440a91.13.1795455129217; Mon, 23 Nov 2026
 09:32:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <2c8dad05-d08f-455c-b49f-d86d8db924cb@oss.qualcomm.com>
In-Reply-To: <2c8dad05-d08f-455c-b49f-d86d8db924cb@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Mon, 23 Nov 2026 19:31:58 +0200
X-Gm-Features: Aa3M54oAbZA1kZ1xq71Ai-WIG-382Uc6_kOIPwZ2e4f-K5zHZn3tFeGZwLWI9zw
Message-ID: <CAO9ioeXfeE040qjCwfmTEJKdOF0yEwimQ=4y0sm88EThJchg_Q@mail.gmail.com>
Subject: Re: qcom: add SOCCP firmware for glymur platform
To: Saddam Patan <saddam.patan@oss.qualcomm.com>
Cc: linux-firmware@kernel.org, ajabbar@qti.qualcomm.com,
        rpallala@qti.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTIzMDA2OSBTYWx0ZWRfX2vlv8FZ0sGUo
 mG9bnVWAuo7I3HsDdrGr8bcwoHwHSrxP8GLsoUDa9ia+J5+R3STyVuhYxA2LDFh1IOtI09CRkKh
 1qIMViY0rwfFBrBOby8XgZfNVj3AsxQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTIzMDA2OSBTYWx0ZWRfX0vVmH2TnbDaZ
 Iw9fRUtbb60pzj2yG9VtxQ9RSKkEbHzRRWZbq4VGO6id/XytAyvv2vnaa/5Db8S2WaqBZRMc6hR
 E40pYv+mSv4lgw6kyHveq1jyHsKMCAEKvf9CvwflZfTduuZuMBCyDF2NwhfKWV9Uhyqtwo7XCvN
 sayfn0tPYNuhXS1tu0R+kRvSSya8MrVSwGIVUbuzT5tgkaUT7UvvMdxyUuu36NttMNdyf23iOqV
 FqWTCt1oLQ3C5T+z4Epn0UYFSVeZqwE2Ye4iOh0hw0UwoX+gCFfrXJH14pKGJYhBqLJ4oBGdHfT
 Tj6K+Mo65jXyqMRFuES4DpuVM1xgcYFlbzAnrMoHnvJ1bvPSm5EUydeP6JL7Y4/2KqVBUptMiP7
 yDXm0ljmDdhYaBjxgGO4ahwx+6QwWqeRlBwvkL/2V7nlAG2iM4y6F5YiU7v1x26qfc3e7rfPhJn
 AKxRzPcP/BIRLTIp6LA==
X-Proofpoint-ORIG-GUID: xYd5FShFlfBp0wqDgKD531ibbrrikH69
X-Authority-Analysis: v=2.4 cv=cYJHPXDM c=1 sm=1 tr=0 ts=6b04789a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=qC_FGOx9AAAA:8 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8
 a=JRUsqlck7zAbCRLFN5sA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-GUID: xYd5FShFlfBp0wqDgKD531ibbrrikH69
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-23_04,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611230069
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 at 20:14, Saddam Patan
<saddam.patan@oss.qualcomm.com> wrote:
>
> The following changes since commit a1ebb5ad7eae3caca60b8b3db5792cf43339ba58:
>
>    Merge branch 'intel/nvl_gsc_1242' into 'main' (2026-11-20 17:56:08 +0000)
>
> are available in the Git repository at:
>
>    https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git
> soccp-fw-glymursoccp
>
> for you to fetch changes up to b2305c1f12600ae935d2d20296380d24308f7c2f:
>
>    qcom: add SOCCP firmware for glymur platform (2026-11-20 23:42:07 +0530)

Thanks, merged and pushed out:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1393

-- 
With best wishes
Dmitry
