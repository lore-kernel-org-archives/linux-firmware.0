Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62777606A32D
	for <linux-firmware@archiver.kernel.org>; Tue, 24 Nov 2026 15:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7xEE1ZR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQj9q7p0
Received: by smtp.kernel.org (Postfix)
	id 21A411F000D3; Tue, 24 Nov 2026 15:58:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1795535920;
	b=Iz1pt9ltfnFvobNtJYmKXdjfLPS97qKq4QOW64CwGD0ejyr0Tdb4EAGr6OQlJGjCGnVA
	 SJYp3VqNq6iMVU9J5aI7SMC6x83u7wzekijujtdtBSK7ZdM/oOrn95i7Wl+smux+0G3Jr
	 2bu9cxSa6b1P2+qJeccsHzkintVPYRvTyQLITmfgvB2OuFeMSZRv4F8bj+A/ZdVTUargl
	 gLQU2n/i4iCFhFzMp16paaEyNyKAxlyh4itliFq1PLGMtWgoAWAdFiJeRDTuzfionHoD7
	 JMpGqCwdCmoG20fwnuykNnfbMc2z6vwxVY8O5oTLImVcKyk/OyxbEAtCFgP855XNqKw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795535920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rlTmXCEHhuYMmO6Vv0CcWK6eh5+QgWnUfoGqY3+JrlY=;
	b=CMHisre0u9TlxmfAkGK9RB/2fC6zG+BdmP4ImqDFSpUw9YUFO9jKw3duzc0/ZSy6meNK
	 JrEUSpmx1AHu1rQMCnlTvafHuJclCj0PHxKdlzFeV6/o+1yGr9IYFXRttOUoT3gPEZlZp
	 wimQeUM8GvFEfi/34ejWA7Xi14/DdaPX5+B7kgOOTKaQ/lFOUeTqr1P1HDiUS3XpWn6Hj
	 b8/WbthsC8evGRpBOfhp7oyQX+fNArrv/XuuopJXPKa2TEwDHjqyOdKWYjQql+2jCb5rF
	 Bua/+pA7IKAXz9DPR2MTaNczGyEUBrUccyM1ZhYshjwJuQCy2d5b0WaUxYpw3jRn+bQ==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7xEE1ZR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQj9q7p0;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4EE141F000CA
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 15:58:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7xEE1ZR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQj9q7p0
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 4EE141F000CA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AOFLK6Z3267102
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 15:58:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rlTmXCEHhuYMmO6Vv0CcWK6e
	h5+QgWnUfoGqY3+JrlY=; b=c7xEE1ZR5NsLq/gA9Hdl8NLAU5/FAG9pfYVwgjkX
	QGo3UiaOZtCql76knjHAtDVIQRqIPe3Lth4JcbXrWF9x3sXULHdAOPNs8/faqHtl
	ihMJMxEzxDpXZYsssfHJv8gkiXPEFosCo8MU4ev56J0ejq+cH6mcEdZKPCejoSrC
	MgMALQLgqjub32otYsgQZxmrgy8hky2mFWuXkboqBO2dtQVSWb/zUhAUrYb2DJHR
	uPRPKxvfZA55UnQ0Gme3qlY3af3xKcXZVz4EocHC6we6OG5ASMmv17JfXAeeCvj3
	JGOKFuJ8IlMl2N+gWMWF7dVEsdxFoumR1ToNxtF3WZoGRQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j5ad7s10v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 15:58:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so5575566a91.0
        for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 07:58:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795535906; cv=none;
        d=google.com; s=arc-20260327;
        b=nxBkRZJ+dZoJzwOhPgxyfNSS9zaXP+4eA7gsEBjOfHhlrb+l+Pqn9zijWPwxcl7l2O
         dSiy2HSfE33MxUc5HxAnyxrt9g7MT9qQC/Aju74xbaxh/ovemFZVOvIGaNIDaHI/XF09
         drZhscMLHkPyR8iIvGOxjZmoFOnGYhBLEaeSxW/VvdFlFOomnwMVpkqm2rlDjSXkhpUn
         KUYDkgkG9t0P1FhlVTukXRcdTnPUCrANOnHLQb0fsaPlLQDVwP3oJ6APbAF5wcS+BPA0
         GJ4kRCSHhr+2Qo+mtv0+Y5ws0+gF0/PHNDcQt+mLQ1TQk0AckwZFRjG9iEHKsHtSmcOT
         MHaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rlTmXCEHhuYMmO6Vv0CcWK6eh5+QgWnUfoGqY3+JrlY=;
        fh=mTuHEZJtwd36s0MeY5WPDZEtVWpvoyeasJZp8A2xdyk=;
        b=T0JB+PnGjxr34u7yNZ4Yi4o1waBLIscE/cCoan1HD4NHe1U/zWFxflXmIuEnb6qj2e
         /CVpgidcb9creduyf/aunhfjumNZcXZD3HmlfHeWnxWPE9uTAv3ii9Nw+qMJnEVKxLR/
         MZQSsvlYXn6ov52hGJlTVhpl8GOskI6lmBkHXHCMz/A6ri5QY8zOQnZvoMrLQRhOsU+w
         bwtuVYgZeIZweFcZ7Sld7hyPgfkhaismJXJcHtvbv34BCEIKfwOfMK0toVOxSbNSCO3/
         yUfqAkVbk4iEefRah/6Pb5uHhNUohfu8iZksiHcrMS+nzK5o3Pw5TDyaF/IfC6Jz306+
         QRQQ==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795535906; x=1796140706; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlTmXCEHhuYMmO6Vv0CcWK6eh5+QgWnUfoGqY3+JrlY=;
        b=OQj9q7p0kn6gPLCyWWDaB2VyrX5j1aO52OAgEODDwh6LONr1sPsu/6rgOQ6oec6Bp2
         0W9WyXudeDVqpraCDXK2saKXXlSWZl3yK+J4PHN/P4r0xAK3IFzFpJBWcu1Hvey1lnFr
         oa45nGPE8zNJWq80qlbI0B212K4pNZrkiNbU0w7pShtU62G8gW2nBdwbIWSJUMDWtliD
         brmQEcIkoDIJkYagn4FAoredhm5rEaRm11j41duTcqh+Q2M6mWspt021YLls0s9ajGVd
         GEjWXwTQuP1UjO36kScSEtcfpooe2gIqfo7xaOfJr4O8WSAWCU+JOOnc9glSB/H81z64
         khWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795535906; x=1796140706;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rlTmXCEHhuYMmO6Vv0CcWK6eh5+QgWnUfoGqY3+JrlY=;
        b=y3LgAwyiLUlYV+N6/f/wKyM3Defnpe+EAAhJr9rrx/HdbmFRwhSJWA+5EHIIAwx85m
         pZKrLAMbKesjhXyi6V/u5vOzpBrjGYXlUASolW+ISpQr3ZnQs+bN7qjONnBPrJx5Ea3Z
         ORkgBCKP5HA5Y3sg3LhH9QyEAzosiLl5ToJW0zX5kIrj6Bi3+z9rocHlb1raD/bTR2bt
         EUXlpo1xw1UVeM2HxvyHk0TZED99kn/w+prrtQpMUmDokWSsnXsMvlLNT7vr/O5topOD
         1tfyDSjIeIEpyAhLYwFYXwtrS2VBOa5U8EReAi854SG8juqWwUjf+0HRRHSwCFvhWdgH
         E7kw==
X-Gm-Message-State: APuU4Z8fLeShXz2QguF8byfUwDMZtknfv09UyPasEbDbhPFNyvulRoDL
	DjXLb6nwOLiGS4yHWUrNP1hIrdjOcEfJlnZDdGV1pbwLV0D8aI3TAoDC47v8+e9FRZVFVXsGIeI
	huaK2fOMzoMgks/wE3yGHOa7bYsoeveoF9c9fgHO42ncxV9ZOcQuQ9iu8O91/cPiSNtW8LlXY76
	j8EYrq4s/ElQddc5+gIt2ojDMOaCFSX/oC9u2t6GB2K4hdKw==
X-Gm-Gg: AZFdTZfyugN67Mctbv3zkCvx6RtBJaBeXiTU6tOB99CIB7fqZ/p1Hi88UtoJLUa6fVJ
	s8w628NdL4Ntxv/aMP+QVT/EVpVJRaXuGUBoPiGvrT1I+wKxhl71qmd2348zQuwaZo8L+iTAIUX
	jPKUOffwyPLLPxoaMPUuJct8dFwvmYTN+UDe21gKyTEHVOFS5hq97hDsiucOCsAhSunv3Ptbc=
X-Received: by 2002:a17:90b:2688:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3b41c955b9dmr13647345a91.46.1795535906298;
        Tue, 24 Nov 2026 07:58:26 -0800 (PST)
X-Received: by 2002:a17:90b:2688:b0:3b3:cde6:d8c8 with SMTP id
 98e67ed59e1d1-3b41c955b9dmr13647320a91.46.1795535905788; Tue, 24 Nov 2026
 07:58:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <9e1ae31b-73c5-43c6-b7c9-d242c050eef8@oss.qualcomm.com>
In-Reply-To: <9e1ae31b-73c5-43c6-b7c9-d242c050eef8@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 24 Nov 2026 17:58:14 +0200
X-Gm-Features: Aa3M54pz2MoLnW2bPjHnZ5BjE0TkkjkzbVppGR9T4HnlfxS0Lhaxx0QGMzC0_7c
Message-ID: <CAO9ioeVeKpaGWPX=BHk0-HhnKqQc_Cd+Pnd9oWnpxHggOAcksw@mail.gmail.com>
Subject: Re: qcom: update ADSP1 firmware for nord platform
To: Saddam Patan <saddam.patan@oss.qualcomm.com>
Cc: linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI0MDA2MiBTYWx0ZWRfX1roH8U5Wb5SI
 zRN03UhRGmi6PQk+FOvqN+yNLnMzKyInXT4SDXKbHACamJnVcC7xpYiNm31JfeHuPKg8Q1vHRHK
 BpA0CmjQkKdDWw8efhqClNLAbR454Vg=
X-Authority-Analysis: v=2.4 cv=cI51IVeN c=1 sm=1 tr=0 ts=6b05b423 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=qC_FGOx9AAAA:8 a=EUspDBNiAAAA:8
 a=v2E8IdOc79mID2kEQEAA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI0MDA2MiBTYWx0ZWRfX8U3BIPoVmg/1
 ykHvO7zubZC/vXrVK+uzGfe8tXpuqgGt4QtaHfp79h5wsDPIeHvRm9/QMUivjFFQwg/X2HVq9r9
 hVir+f2ue9cXI7yFHbZSTbrhoj5btnSSfWkoEaIT0l6wSTfM2r3fzuc5N7luPjL/Kt7QayDDDcY
 7FAwABl3ze1/bQaKWycDvcBP3njfvtu3O1D5RWl3efCAK7hUai4frnJOtY39MxHjCnuIZICUZ6E
 Zerrsp1HvhtRPV8Mvu6nWeJ11Fw2qneRvEZngU3leULS+AePOghCqMNeLWd5kdaSSkHKnQDk505
 QYJL6Ur/3qX2bVTtzwU3TYNPjwg0uMgJDoN+eQSO/JD94Q5I+XAGRfwsBT1/Xoe+7L6SbaKhVmn
 8cXHyNiB6+f2riMSF3c7n/a85ogRoe5us8VUK0T3XtbxNhmfXJFF6G1OAgIHQ0NHnb3ImIu2Tqa
 XI+hIhJEvubzN2Uu8Ug==
X-Proofpoint-ORIG-GUID: fSoTAqmba4O7Xl6ORNu4tNo_znxJzkQ5
X-Proofpoint-GUID: fSoTAqmba4O7Xl6ORNu4tNo_znxJzkQ5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-24_04,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611240062
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 24 Nov 2026 at 14:43, Saddam Patan
<saddam.patan@oss.qualcomm.com> wrote:
>
> The following changes since commit 9a364ea424155016663bfddcb37a64af4a1fb927:
>
>    Merge branch 'clo/dsp-fw-shikracdsp' into 'main' (2026-11-23 17:35:10
> +0000)
>
> are available in the Git repository at:
>
>    https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git
> dsp-fw-nordadsp132crm
>
> for you to fetch changes up to ff57e126410d68ec1ec107f3fc14dc361184973c:
>
>    qcom: update ADSP1 firmware for nord platform (2026-11-24 18:08:26 +0530)
>
> ----------------------------------------------------------------
> Saddam Patan (1):
>        qcom: update ADSP1 firmware for nord platform
>
>   qcom/nord/adsp1.mbn     | Bin 3470272 -> 3486656 bytes
>   qcom/nord/adsp1_dtb.mbn | Bin 73728 -> 73728 bytes

Missing WHENCE file update.

-- 
With best wishes
Dmitry
