Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D37D606A31E
	for <linux-firmware@archiver.kernel.org>; Wed, 25 Nov 2026 01:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DEdBreRG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gUrFv/4e
Received: by smtp.kernel.org (Postfix)
	id 1F90B1F000CF; Wed, 25 Nov 2026 01:05:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1795568743;
	b=erURVOJJB1bvNFMZMTixFQrmnvHFJNQpYqw21BmIRjbbmGE7BwUErf/q5xC44ZDpOxk3
	 tJeZTp9oK3cnV1KFPbqZNW67xEOwJar7HjEksHgB7l4BrrAe9imjh3APybGqrwLuO6CuR
	 9l9M/AoULRkD2LBpJJfmgXlgs6PBLJXmv2kiglSzUW1f/lAkMeJqs6Ckfm4tZpQfmJgfZ
	 13+gGEYwnZatEsx9oFOn4rP31Jx394v3FnJJ7oq2cVwJL3ecXZUqCoIQhMgaUMaQXqM+/
	 j7631jsjbKyJFulMVaH44TRELkGE3EJvtpp3Rz78/XxdhipoxD0UHTe2kc56PMEykUg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795568743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bEs7Pb7+IC/S4yeI/afxEpaW3f58M+i1dEZvG4jy/hY=;
	b=B3DDbe81Gclh7xJUVIH7Kn2qN3sslHCbJSWBKZn3kZLZtjQwD3Wa6sb3dA2x1a7Cdbr2
	 ux3xipogVo6g/3d8TRLZJYd4k11i5+nyie61rLLyNhTSf0y0CuSfGks66EEz/S4wYUb02
	 1q6OcGcJwIB+ONUwSAO4vriebpfn6PWlyakW+6zv5vieDnpxcqpITlAfKPELyOSLjPBrW
	 53gy/Ejdj7+c1m95DHdmGzVTR5TCybg7c+zJczvtb0RkfG0NaQcdLwKwzGWIPZBBf01uw
	 F1Wt8oVONNwMVgySHE1gUyCUNs7TfLccMxuA/kMeUeesEUf5ZCuVa/e6u3ZUatv1zMQ==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DEdBreRG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gUrFv/4e";
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6775C1F000C4
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 01:05:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DEdBreRG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gUrFv/4e
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 6775C1F000C4
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AOMaioT2656149
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 01:05:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bEs7Pb7+IC/S4yeI/afxEpaW
	3f58M+i1dEZvG4jy/hY=; b=DEdBreRGCMtDNuNeA1O3prVWBOmMBXRKj816Ychi
	YuY5Ta8FobDOtCDynNxcyG53L9Vk3oXSM44tTRx1Srk8Kysj+5aG6z44jHKD4gV8
	2VKOjhEi5DHBxlRMlYciAR1QFvDMa1RXM4om7pF1vBPEYHc+wLxIIBMt7emgbTbN
	OMoVf+ba3CV/q5oPu8NpI8JSV+fZ0k94YZPJXHqYPo5lG50J3zUPpjTfgltQ10TF
	4VIuIvqy2Y2rZdxadEqC2SgrHrohmL+q1ytc2KXCUgqaOCGQUw16ZFT26kF4ni/a
	JUOF3y5ci4cxodsX8OF7n7QxmBshtoq6x7U8Y6zqgqkgrQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j5b802un8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 01:05:34 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b08aee6b3eso4661464a91.3
        for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 17:05:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795568733; cv=none;
        d=google.com; s=arc-20260327;
        b=qzy1QAI6zh6oCTdoAobTElJhS7R/AKFINzQg/EyiSS8ZYb+UncH5GXATKs/pytMejF
         kGAXsgHHEDiNwex9dmu5z9TBQB6uYauHxv5imFXYPYHfzIbZU7UmlK7FmWzI+OM9qTlQ
         PAr3/+g12olGY0m79bUmISivvqtGmkK717trgN18dU6aUA+zDK3gmayC7D35NhcceElh
         UbumdiTeXMIJKXSivW7LFdbIB2UFJFFLEmGHeTZeNZ2d12LMbTJrLgk84VYfU5YRPfxf
         tKBC7WRQl0wsZ4dPjJIrU3b2ACX0r0G+JLj/s4GxFm6zyJ+iuDhhikkEKTEuuEnefzZ4
         bHaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bEs7Pb7+IC/S4yeI/afxEpaW3f58M+i1dEZvG4jy/hY=;
        fh=mTuHEZJtwd36s0MeY5WPDZEtVWpvoyeasJZp8A2xdyk=;
        b=MbA7olJqX1jSAWFrXrNWATHuzMutbILKSufyfRJIKA6v/RkWubCVQlrIVs5xOgcdGS
         XRN9nk1Z8pU22SypyLZIr4gq1vFZGPqLnda/cZDppe6z83rLKaxh7cN5i9Do57MhjtVC
         GK0hH3e1ad/atQcVc8pbtaNCUfFXexbz6T+Tn60YfvrOzfyvMwvAhL668xYj+myjVj8U
         3unIAm+bWyS6oOaEtBS/r9XG4HUETl2+mYjJKKRMFZ9C5Re9IJ5TMxnTrvbL2QV9avcw
         rL4PiNKTwu0LxFaeXMAfPUTFjzUMUv2CV5m3CzhHOwvoBMJCDETt+UBYzYZ+sOSpq4eu
         W6qQ==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795568733; x=1796173533; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bEs7Pb7+IC/S4yeI/afxEpaW3f58M+i1dEZvG4jy/hY=;
        b=gUrFv/4eR539e/4xStoRohdhv9d9lvzObvxrX5V5OOu6MB5vbI2zT9+UTio+R3673A
         gdAW50nZ68eRZS2k8piHQ5f9u7RLbVIJ/bSpDO8OoEF1oFSNE8/KxnI0VGNtfpZye5Vu
         NmI0VskydqlNJOdQCl0FEpKCLohfnmi8ixfu+NC4GUhWKHurv5hRhoF1oaCoWDkV+ygl
         Pqpsi+TiQJI0+5vVUa+H9F8fcd9yJgjGL/WxMOBin7nYTSSKOKYtbB0A+Dqf/HqUnSrw
         tirfO0608PRK5ixIKItnIhcjFzdsuLlilLhSWJIDlR5qxz83sSjAhXJ+/XfwVn7Qfike
         /UfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795568733; x=1796173533;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bEs7Pb7+IC/S4yeI/afxEpaW3f58M+i1dEZvG4jy/hY=;
        b=gvC2JKCrXo6RG7+IaMCFazKT0EufDUJA+M+VI7Cr3fLKFzQvSCWblZF7R88CyBw+1V
         jxlpMrnXYr9794qejI0xRJ1FVwTrANSiz8aBsIs260c2r4ftqwpDF6z/Z0fZ/67RiDO+
         eYRnVvrqkz9rP2Lo3Xjw8YI6/+s6GTNifL0YGmcsW87fTTDimyVfPYYM9LHCemYliYrH
         DUrutE2SobibIcV/8ghgHvf6jvkPGb3+LjE3cRYnS0XSviBlFlagU7o2KmL1jSuETpIG
         BGQWjN8VZuk0VJJFe0yGghiW2Icuh/Qn+PapVS2J3vGEBKJ9BNfQeslcBNNyRkwix8n5
         24aQ==
X-Gm-Message-State: APuU4Z8Qc7xXvyUL2av16CS8eXGqr0/K/9x/DUEjqqFUIKtkPi9l2PEq
	1RnNoY9C+5Gsx6FzEk+Codrz5WRSn/hInDxtGC6F9Unru5fmyUdK8OqRz1GbXGExB2my8mjA9Y3
	78nWNFTijQqMc3/LCCorzvoeS1ZJfZLrMJ7Xhvpv9gyxUcGpHkKKyIrk+iRwFv0+EWDkIhHFyix
	7MSgcTp2Sz/9i6h0idLKaJOvri2ndZNa5zMO0GhWwqGPk6ew==
X-Gm-Gg: AZFdTZc+fPnkmOWJu0J0qejU1LUdXhW2eFB2QrN+rSui+pqPdIwMWb+CqrGRHUpCWb5
	YmatLmYfzHdaNhwakKk4GlXyR2n83hr/NqGZ4f2sH1OwqF0jJytQe5XXLhTlshP2YJybHOmGnki
	aI2W2NIF/E6jEvKQMVsGZwHh1OrCYiYSd8hCB9xSnBCRNBC5+BpCDs2Huy4ew7pHj5JvlNt58=
X-Received: by 2002:a17:90b:5346:b0:3b3:b61f:52a0 with SMTP id 98e67ed59e1d1-3b41c8d483emr14724574a91.22.1795568733022;
        Tue, 24 Nov 2026 17:05:33 -0800 (PST)
X-Received: by 2002:a17:90b:5346:b0:3b3:b61f:52a0 with SMTP id
 98e67ed59e1d1-3b41c8d483emr14724534a91.22.1795568732473; Tue, 24 Nov 2026
 17:05:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <9e1ae31b-73c5-43c6-b7c9-d242c050eef8@oss.qualcomm.com>
 <CAO9ioeVeKpaGWPX=BHk0-HhnKqQc_Cd+Pnd9oWnpxHggOAcksw@mail.gmail.com>
 <763d6b64-9f92-4247-8557-5cac348868e4@oss.qualcomm.com> <CAO9ioeVST7_UPf3A9u9iEufr9Z-Mp0LbWuV0fGVqd0D35ufp=w@mail.gmail.com>
In-Reply-To: <CAO9ioeVST7_UPf3A9u9iEufr9Z-Mp0LbWuV0fGVqd0D35ufp=w@mail.gmail.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 25 Nov 2026 03:05:21 +0200
X-Gm-Features: Aa3M54r-Pn2SkyqKu8adI87bZosNVySTUHq1D0Zt7tPFWm1H9i6Ei0UX3uapiG8
Message-ID: <CAO9ioeXkZcL_wYr2AGW7YEWUgZi4-pjeEKu7Ht2YMnRjXKUtpg@mail.gmail.com>
Subject: Re: qcom: update ADSP1 firmware for nord platform
To: Saddam Patan <saddam.patan@oss.qualcomm.com>
Cc: linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI1MDAwMyBTYWx0ZWRfX6LrcZZ0pm40N
 VKnKgDOyRTRL1RntSycWqFARxOteW6CpWOGiRZcmoXfD7eUIk1Aj0D1nR/zovhrJU2iO5VyNCIF
 qBh+m+QyuiOZdunKvL09zuVS5PeViTyDKJ1+M2p8fUEdFnuqG91O1lMP1nckE+dSI8z/K9682bK
 nwfXUYeLvKmTS3gCu2TFVTt3U5PNh/PgxI646MJkwBY2foD1Eh/vId17Es1qpex6kaRr+yLAUSC
 8vRzgsBzZoCxMMi/JW0OhK2NyPBdDead+9gEDgwzIhHEmr6GIXMy5y+IwRTOWdQoGK4PMmtg1tZ
 CErOxZTR1kluFcWsiTS6bacVl2dyTeqWqqAuuVK2noVImrmNDx0HQO7fA3YPaWxxgqky86EueQU
 JQl4AKlQqx57ghyIYN7wOyVBtutKPfW4aTeJ5TiIjOeV+ADPIEV5mektN2wJpXAShFX1vv1P4+6
 SYO31gap5AhRhnXHVPQ==
X-Authority-Analysis: v=2.4 cv=K5W3jCWI c=1 sm=1 tr=0 ts=6b06345e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=qC_FGOx9AAAA:8 a=EUspDBNiAAAA:8
 a=IP3NdqgthtcBiZHirHoA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-ORIG-GUID: 4Nl6Ad3L75g21s3JqE9P3wmRWMqXHt_l
X-Proofpoint-GUID: 4Nl6Ad3L75g21s3JqE9P3wmRWMqXHt_l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI1MDAwMyBTYWx0ZWRfX4d2Alq+pBNKJ
 x9ESdmh+pFPtkXoi1N0o7QT4lWGZiJQxddMbRWgt+auCxzJiWK+jNagD+OABacXkbZcmCJd0tJN
 A3Cx/34ZWrDXGLAOIXKRuqwptzV1Ho8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-24_06,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611250003
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 at 03:04, Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Tue, 24 Nov 2026 at 19:27, Saddam Patan
> <saddam.patan@oss.qualcomm.com> wrote:
> >
> >
> > On 11/24/2026 9:28 PM, Dmitry Baryshkov wrote:
> >
> > On Tue, 24 Nov 2026 at 14:43, Saddam Patan
> > <saddam.patan@oss.qualcomm.com> wrote:
> >
> > The following changes since commit 9a364ea424155016663bfddcb37a64af4a1fb927:
> >
> >    Merge branch 'clo/dsp-fw-shikracdsp' into 'main' (2026-11-23 17:35:10
> > +0000)
> >
> > are available in the Git repository at:
> >
> >    https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git
> > dsp-fw-nordadsp132crm
> >
> > for you to fetch changes up to ff57e126410d68ec1ec107f3fc14dc361184973c:
> >
> >    qcom: update ADSP1 firmware for nord platform (2026-11-24 18:08:26 +0530)
> >
> > ----------------------------------------------------------------
> > Saddam Patan (1):
> >        qcom: update ADSP1 firmware for nord platform
> >
> >   qcom/nord/adsp1.mbn     | Bin 3470272 -> 3486656 bytes
> >   qcom/nord/adsp1_dtb.mbn | Bin 73728 -> 73728 bytes
> >
> > Missing WHENCE file update.
> >
> > WHENCE file has already been updated as part of the adsp.mbn commit
>
> But why?

Also, if it was already updated, it should have been mentioned in the
commit message.

-- 
With best wishes
Dmitry
