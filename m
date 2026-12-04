Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B49F606A322
	for <linux-firmware@archiver.kernel.org>; Fri,  4 Dec 2026 15:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U7YWLoPz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L8Xsl8cj
Received: by smtp.kernel.org (Postfix)
	id 4CA001F000C2; Fri,  4 Dec 2026 15:09:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796396958;
	b=hy1akQOsX/4A1hG80DrZPqdubrnBNrElCyohxokEIhiSRzfsguydcfZCHf3xV/bqmo8Q
	 hZYRoRHUamyHy4EglNmhAibSs0e9CQjWObYInrBlviidM1vvrVk5uH/35XIg7IMrxVWcI
	 K8rTIXtvqCU25khTv/5+RzqpWSheSmoTnkyfpfBpnXR7kwbaF2zLpyFMw9y1K4SmkecLr
	 0Nl9BAuLu+AW+N0UsMh4HpFcJ/Eq6npO/Qm3VR2LxYhdyjXESyd/k6alnrGKeoq1mRoRM
	 Mxwp0WfDlYrP12U9qoI2UWEGGJJfoR0157Sth/tuSRFvien0D0ve01JdEvHMxyn3K1A==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796396958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ge3V7rFQ2AQF5j0YcoylKYnoyhsJ3v8HVxcAoVr3D/U=;
	b=bUfeUeGvbe4FCCW1mM7xLWr+k6dj+h+HTOVUJFbH8vppCRlJziob5PjMuGs3CM3gyPKm
	 hb69wnoDnyEeQhwheXB5zKlYjyaCy64z8IQLqaTB7PGM+xOuR5IwF87fn+Uz/86Hkkko5
	 Mit9SbXA2NfLjrj1uXI2ETEregQEQ1/dlU3+qWqJIZIlPZ4Mayabrx1QlzIMpb5rrD4BX
	 yXsjM+ITkET+tKJO12lF+MNLLZ0b5tJSGbvJpthxwlvC8s7Eo11qM66ciu+7P7C6hrmGo
	 cqRhg+34qKRj+tzQoDX3ivSxmfIY+LHfpUj+39N4yM199R42ynfG47KwfwIHG4cWlzw==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U7YWLoPz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L8Xsl8cj;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 839BC1F00897
	for <linux-firmware@kernel.org>; Fri,  4 Dec 2026 15:09:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U7YWLoPz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L8Xsl8cj
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 839BC1F00897
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4ERrma1415736
	for <linux-firmware@kernel.org>; Fri, 4 Dec 2026 15:09:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Ge3V7rFQ2AQF5j0YcoylKYno
	yhsJ3v8HVxcAoVr3D/U=; b=U7YWLoPzyF+nNVr53qogIejRcnfWtw4bYUzcaCJO
	MdqugO5hnj9hdegoYhAjvCNXkLG/4ZZMWUyPmrHi2OumBzxUtmEY6irkCS5DCpmK
	C7FXarNzdI0/JCDOyZXjNEOyCmeuC9SvVK3Aa8xtWQBCXTsR4v76XDSN4XXUQzmx
	g/MWlFj/7YQrVnx96Q0fcl2fVebTzTuEJ0SbXWl/FLpcdeeMSUftc8yTrpd8gwi0
	RJ5G7D8myEYlb+hxydKx2srrZo8AYBNY83oOhS2iJPmVbjepiEaHWke5VxN8XsfU
	Xu4EYkLyapzCAfYqB1ho0iikQYmhuCNtAGIrRcYnnIMPyg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r1qwu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Fri, 04 Dec 2026 15:09:16 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd652c0385bso660854a12.2
        for <linux-firmware@kernel.org>; Fri, 04 Dec 2026 07:09:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796396956; cv=none;
        d=google.com; s=arc-20260327;
        b=R8mvf48YXhNLacZDlGo7S9ZzvNSSIt0wRyguzJ4/DmDJU35A/gvjtqI2EZs808OF+Z
         HY4alwVAi4HiM4evkJetPFSwipY+Zz6/Sfv8Ax2iZ6JJj/Az0SggGBOi4Y5oDVDK2y7U
         vcB/nR9D6TMLXvmcy2ybZXxIWC9odSqjDwyPVz9hCqnP4xITDkUJYtmzcdHYL37tgF+3
         cG6eonGgDVHVP3wzkjjz86jGDQAUJ3jZkxmhXyhEqyHZwuRgnwxpJgICycWrWhO2sIz+
         EoT39bCijLhAR/Ls6TwBnUCQ0DOtgh/gHUAOhmSqKRhnUhT8Adfx8X9JOrOgV+TKBAyB
         /dhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ge3V7rFQ2AQF5j0YcoylKYnoyhsJ3v8HVxcAoVr3D/U=;
        fh=mTuHEZJtwd36s0MeY5WPDZEtVWpvoyeasJZp8A2xdyk=;
        b=HZk/jc002Ol+CcroOkizk3wYXFWhuwMgzkD+XSGd9oJFNRztk+izevdfiPIXzYSRYW
         k7ZpWAY9jFtvAMmuJtJW5H8I8Xdpojqf5Ede5KHOMdLuOxPgGQtIQv6ilJgYQGYPNY9t
         t7Iz+dQj/xF6ABq5pWE3a2YQxcwB0qa0hyISlH2cHOacAwoZL1+cdxG8U1xFIlRYk49l
         vKf1kldnEKWFGamQusW9hYoleZaJ1slPj03CJ3TJxanDioxUgFrGzm4a89QT611ObyNZ
         uXH7niIlHIpmnRw3th9oTdoaLRJnXu81ya43Xkq1t0Vz1TA1bhjnR9fWA/EsDCArvrbn
         YJbQ==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796396956; x=1797001756; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ge3V7rFQ2AQF5j0YcoylKYnoyhsJ3v8HVxcAoVr3D/U=;
        b=L8Xsl8cjFrtn4nmp+7zMtYfSuqcnZpZDaCF+pwLO2w+ikBgO3mmEAAtxEidlABr7wY
         q+bQ5r0LpHxifdLkta4IpmoEgwQWUXba7Yf9ldLMSp4Tj/+us0UF6lJYEeV/Mw3+CFx3
         5Pg2DT33NolDIFT21TFPyN79oTv97rlpy1QHDzrze6UMl4Y6xySIQBVA+CkzOeHMfpQu
         iV9frPoxcwl2v4P0eqNRfNeAgF0esV+UysCqojM7AcSaVO/Qb1Nd+gp43l5oGTAmAU/s
         /YDJezGDFEqCnDtIrQObDri3BIwSS2cgxpa3AXaqeY3But0EmFWrOogW7ixcocLgAvn6
         wuCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396956; x=1797001756;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ge3V7rFQ2AQF5j0YcoylKYnoyhsJ3v8HVxcAoVr3D/U=;
        b=JachjmlINYAx/HbP2hAGBqUT0DZ/dduqsZTxZylpaskk6T0W0x9kAdM0PtDp1+lUjC
         lv8mqDXllpsuT7y9S6ZmYk473992K1pSz504ymOJ8LZf1ebUf+ybJN6ohyiupdYVnYEZ
         JZNkRG8pkqrKuvmIs+wb5JeMNKTpvEMSbetSoIjDl0GNm/PsBZ5pI+2gYa8pl10JqtQq
         yUW4bP0MmbnC1fcq5edvlBu5YJAVOB9sik8C1PlEWmSvjLc92V+B/34QCIaWrieoD0Ug
         wCwqO2NnH5Z4l9q2E+J1suON8WnL106hcwmGRBTxlOLQFwd69wqA2KNKM2sDBe3CRKMb
         yGEg==
X-Gm-Message-State: AB4q+uHSbOGQmkxy97M0S8Zf5XAP28nGavswrs36C4APKL/NG7p3c/30
	xmDBCAPMStjmViPCABcWFpot5lI6gEDr0YZARnN4/0jYWkAcLvQB88LmaYZKdMPqK13q9bGvnOQ
	X9CA3JLlWL1E8DNRld/rlNAgDygkEL3RzIH9fERP0bFCQMTrtqCdn1D1nBwqi7+5MFmXTp8kqpg
	qCOjHSp8ekQaGm8SFdQlDRM/pj+HCZu3ImTxjAig==
X-Gm-Gg: AZFdTZfNmmUg0Qs18vqensJNbkmebXabTY5ykCBC2Nkh4zZsubHDqhPJaZGJU/6cXZY
	zAUGy9H1aOAiy5TRBahMAIldm7os0uNTa5ZyFhF2m+IcmuVC79KIfTNHlp8Mx4ZALkmkM4tmwPZ
	X/7WsBU5mlx0VWOWfYhXkgPvsnRd9XaO8b4CzfIOile75Ad701gynTW6p9F++gY/q9vewPBn9YZ
	toI3O7IAhawscS/
X-Received: by 2002:a17:902:f706:b0:2ef:dc42:10a9 with SMTP id d9443c01a7336-2f1b9ffd187mr21204245ad.7.1796396955892;
        Fri, 04 Dec 2026 07:09:15 -0800 (PST)
X-Received: by 2002:a17:902:f706:b0:2ef:dc42:10a9 with SMTP id
 d9443c01a7336-2f1b9ffd187mr21203935ad.7.1796396955296; Fri, 04 Dec 2026
 07:09:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <5fa8884a-7458-42ad-872f-2cf221384c83@oss.qualcomm.com>
In-Reply-To: <5fa8884a-7458-42ad-872f-2cf221384c83@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 17:09:03 +0200
X-Gm-Features: Aa3M54q72woGxWrKrcTxp6_4FGr8tT8xnbTSEMYDqGzdNkGHbsIIBa3mB5DxbvY
Message-ID: <CAO9ioeV5fFSiwwGqE3JCxffj3PzuybpEfpBxx8thXJ+0=awVOA@mail.gmail.com>
Subject: Re: qcom: update ADSP1 firmware for nord platform
To: Saddam Patan <saddam.patan@oss.qualcomm.com>
Cc: linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MCBTYWx0ZWRfX0dECqxVvuXWk
 /FvcFDKt9zjV5cKNkRnLpCMiYkg3HEpI0ipMvzNuFEi+VB4d0eOA+H7zg+fIDZ/vHBtpBAPd/O5
 +6VLIyDbpoyv77+UD3cTCjGgPnStyD0=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b12d79c cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=qC_FGOx9AAAA:8 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8
 a=TixSEbLY7sKKY9tMPYoA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-ORIG-GUID: X5rjzJjmFV7CmWrpCyD4cls4s_cKCNH5
X-Proofpoint-GUID: X5rjzJjmFV7CmWrpCyD4cls4s_cKCNH5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MCBTYWx0ZWRfX4AfERWbJ4AV0
 abEAPHzWi92Hfc+0uEoorKvPl+3ugD7QrwVF/FPrbqiX8RyKWE/gr8ebtsdOfcq0scqoTm2Xstw
 mVbttAIIQ2Y9Er0qQK7Hogx+Pn04Jx2lR12zqH2twv6JCEKhJHmJAbDJdC12K3suPBR+RDJ/mUC
 fjhaLpvTMMyvx+k8+ZinuKemHxaySlo/AhjtWG2RM/pcTy5WUT+VyRuU2Uyu/GMVrwHzj7Pvd8u
 yeq0+Xqoc0cv8CDt2qJ335FxDTnCxllXDjsgQPff9Rl5WXeySBPzDxTN5Tc0lzIs+K2U2PayBdG
 V5P/4dtuWpA2Fw5dkxglKdoeHBb7RWgQ5oKQhkRe90+NHMddPfm2Bh08nKtNCxCqWPLtq+cQEOi
 OvOeZiUcmiAEy00PGLbE+vbiKBxzZLMNJnPyt5+A4lCYS5hKFrYxfWYphvAiU/G2g0XOBgIuK6F
 GELYBSLaIyKK4talBAw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 impostorscore=0 malwarescore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040060
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 14:16, Saddam Patan <saddam.patan@oss.qualcomm.com> wrote:
>
> The following changes since commit 90da71ea71c46ec8c503e6a523008c7430ca5d1a:
>
>    Merge branch 'qat_4xxx' into 'main' (2026-12-03 04:25:02 +0000)
>
> are available in the Git repository at:
>
>    https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git
> dsp-fw-nordadsp1new
>
> for you to fetch changes up to 4fc48c9a3e8ed789eb05303bb7a479ae755a2c5f:
>
>    qcom: update ADSP1 firmware for nord platform (2026-12-03 12:27:08 +0530)

Merged and pushed out:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1427

>
> ----------------------------------------------------------------
> Saddam Patan (1):
>        qcom: update ADSP1 firmware for nord platform
>
>   qcom/nord/adsp1.mbn     | Bin 3470272 -> 3482560 bytes
>   qcom/nord/adsp1_dtb.mbn | Bin 73728 -> 73728 bytes
>   2 files changed, 0 insertions(+), 0 deletions(-)



-- 
With best wishes
Dmitry
