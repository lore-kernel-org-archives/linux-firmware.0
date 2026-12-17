Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480FD606A32E
	for <linux-firmware@archiver.kernel.org>; Thu, 17 Dec 2026 22:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S5byZMGJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OEW7pCX0
Received: by smtp.kernel.org (Postfix)
	id 344DB1F000DD; Thu, 17 Dec 2026 22:18:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797545926;
	b=tK0T91Nn2MNMDq6v8S5WHhkJQBMiQnxFCEJZzPeITjFnM8jKNKmJV2bnTCKAPKe0o79U
	 g2JraBKFkIeOIWNSAVg1ha/qLl3eOv3J8bL1t4r+F4OtyWWXb5AtaKtB19QzngYXzVMA3
	 1rx45iuK1ez+pUioSECVfNCPvfgwcAGWzDJLRpyn9tzzCWCqJoPF8Sodvu3qDhT1KOXaZ
	 LqZK/XObrVor9Wjk9vjkghE9Zxe9iXQ3dWDelPCJnhkZ/YBVG02r8GayjYrnJiksnZZMa
	 idvUsIh/VmclfViIcp2Tvec+uLO6myKsmMUGt4x9BLovUyb6ZOqPJY9XOnjYeJZbBFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797545926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=skNUS6K9wsWirGG1oSb5swo7O3ifkyXZjSIq/nOFAOA=;
	b=1mTWtHBUD1hA5deGL/mXN2ypD1+q0Z+7ime0l8mROeEUjZ9WDIphjXc3e7fAg0PDeMCp
	 mCCz979uCYCGezLIdr3zZ4EXCak1R6C5MoJfyR2xrL76NncyRFEPQjq6FEKy5I5YeO5lF
	 b9KRCIgPiIbbaj554X6Yv54CS+1APZuMnStuxpWcLGapElpuw30ijPN83FNPkaIAYsL3r
	 rM54w2yvtv+xc2vmpun12D6wL2LO20nTCxoaT6Okt7o2vpohFRRCsjvfjOwKx+ZGcvp7y
	 tJ12iptX/rjxh5mD3tlw7xDjod9yfF3kkQyEksV3wpLuYv7aVad7kZmfU9S4A764rIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S5byZMGJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OEW7pCX0;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E7301F000DA
	for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 22:18:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S5byZMGJ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OEW7pCX0
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 7E7301F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHLopBh2449546
	for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 22:18:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=skNUS6K9wsWirGG1oSb5swo7
	O3ifkyXZjSIq/nOFAOA=; b=S5byZMGJzmjjLUOF0hJTKa26F3SQyNoU433aM+AW
	LlXjXhWCf60OMB+o1iyEkAbhkB9R6PT92DznoFXLb4ECcH3mPMHkHguDhRvGLEOX
	WHiSrft9N1NC3PqKmrpwBj17IyccElinj7kUZqfDpruhp8gaJvkofrPO4C/zoRtW
	RC7vVfBoLb/1eXazV2/9wIWtX16m5cu8L/pjL9mTfCAOX2fWMx8B864Ebdw/lw+H
	5zY4CfbjN8XPiCkNhNTjS38wJQsnJnRkgdyPzzHetOUVwd+CfuLqNzUBSIJL5MAz
	wdn6GH6wr5t1AvdyMz/fHeOfza03xy0x+lKzLdn8CDWNoQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90ssq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 22:18:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-948d83322f6so205504885a.1
        for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 14:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797545923; x=1798150723; darn=kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=skNUS6K9wsWirGG1oSb5swo7O3ifkyXZjSIq/nOFAOA=;
        b=OEW7pCX0PJFiRIBIJtloiP4V22tPFiGp1sqSy+xKANTz+c5874pKVhvhu63xHcv8tZ
         ksjhrRvZLoe4fEBf0rIZCvEe4AF5OUJNgk2XrtcnK+0pNZNtlOsfjHxC2qawBUFZw/O1
         QtiSQuHKvfOUg+KaEC3MhLZG73IOsG9VIwci7TkRvXPHM3dR/nrNXK8Zt1rvobSP+rFm
         9cxOiRXw2OOfBkfX+2w2zr4Yxn7eclk/YzMSMbEaDNhxn9V2U/TAmIk4U/Ph/EF33hwO
         mcl2sqUwqIx5Y1LLP01YD91AYf8HhUoPSaH9hXgI8kQ4jOLYAVMUNIUX4Aa1dIlIzBjl
         UtLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545923; x=1798150723;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=skNUS6K9wsWirGG1oSb5swo7O3ifkyXZjSIq/nOFAOA=;
        b=l1B0CwBpfaYtLQf4IXTZsJyl0CoPiXWbOvdiHLfa8+aoieDF0xvuQ9nkVR+yUCYJCv
         /20QxGSehUGiqIO4e1hBd0y8zzGVy/oFD6+MSnJlvtlofKmWQ3pMy5ZzIeOQ2RHCCdQl
         DYJ+Ee3A8PaD/tzOpBnzVVMTClAurCqyyARxMKBT+cgZ8hGRef25sMfhCKW4vJXFzVF1
         LdshUzEbuoryRd2B/+GLvfB+0PDiuHohl9+y/xROGvXlZoQ7eKlIQlFCGrAhz0O7Ge8g
         8EteJdkb+I3WqjT08RhFhfv9tBluiHfZVhMFe4Q3qrAk9lgyHRvgwQStXdK+p5jmKLf0
         pd5Q==
X-Forwarded-Encrypted: i=1; AL+hErHuRWn98VuW+NmdHjVERLIlZdZmbxWeOpsvK0mMFFITkb1l2SJAM4/osPahDR5dOUbHT9IDA10piOUsNPVNzA==@kernel.org
X-Gm-Message-State: AB4q+uHM/Ijr9CXbYfW3XYlsHTmP579Tv0gcMnLb2RtvAJ7tpuGzP3si
	QBU4ZHJwF1BbXgaqzqDXRH4tUaeYhDZjowvlwzJUn7W57WuM4qplbaMOtfB315MD6fCbcXcJPJO
	BA4kgANMEUsK/W2sXNoM+Jp2vuqAJgmsep4+4BSDMP/5GypOZYMHFIo+4bU+dLmA=
X-Gm-Gg: AZFdTZeG5kzAWJWQJHMvNehl/gpkMQXZ9pVAMgwX0liwAYpHJyUGgUEovsH77CaqdBK
	llOMnvj3LTTpIMNYSM+O06IyIpA/P/OIQfU1Y9/TxaTPT9VEhNhcyI4VZ09Lyb6xa+l1kmWZ1iz
	pRR3QlPbiGsLNI/jKn1ztzXUHpmT4Yu1FOnWGRLB9qdZR8kk33FSiHXaMUedgz8FlMWPl1DiK2p
	zlbO7AYWXfzx0nznnZocECAk+wIGeKU482ZEvDBOiUFwZ5dOtyf1myOh41fDzDfv1XoA84QFMgQ
	isHKvUdv8jmLuEzfSbeoeVzRGsePN24TAemU5oz7cCcuEcwviqEFZAncVwMl5sqjbaVE+xdd8eS
	go0hEdNVo/VRqDcZsI+wW1WLfJxrQu3xHYvBX811Vy54uf4cPcKdTywNxuEhVHoRc3GXupanAPl
	m3LILQha86wXvWOp4GCMTr7+BiZ0znQSK1LaIkX0dyg5auD5rEFp1LEBlX+s6FiUpRJ5vpPqpv
X-Received: by 2002:a05:620a:44d1:b0:949:5872:be1b with SMTP id af79cd13be357-94f126ca7a7mr588955885a.39.1797545923225;
        Thu, 17 Dec 2026 14:18:43 -0800 (PST)
X-Received: by 2002:a05:620a:44d1:b0:949:5872:be1b with SMTP id af79cd13be357-94f126ca7a7mr588950385a.39.1797545922700;
        Thu, 17 Dec 2026 14:18:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ba249cbad8sm14868431fa.3.2026.12.17.14.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:18:40 -0800 (PST)
Date: Fri, 18 Dec 2026 00:18:37 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Korenblit, Miriam Rachel" <miriam.rachel.korenblit@intel.com>
Cc: Josh Boyer <jwboyer@kernel.org>,
        "linux-firmware@kernel.org" <linux-firmware@kernel.org>,
        "Grumbach, Emmanuel" <emmanuel.grumbach@intel.com>,
        "Dreyfuss, Haim" <haim.dreyfuss@intel.com>,
        "Damary, Guy" <guy.damary@intel.com>,
        "kyle@infradead.org" <kyle@infradead.org>,
        "Hutchings, Ben" <ben@decadent.org.uk>,
        Linux Wireless <linux-wireless@vger.kernel.org>
Subject: Re: iwlwifi firmware update 2026-12-17
Message-ID: <qqq2xwr225d2bclitkcgoch7qfei37dhr5uairw4qtehncf5s7@l4o674aiahdl>
References: <DS4PR11MB675443590D4CC845A7A04C3851A35D2@DS4PR11MB675443.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DS4PR11MB675443590D4CC845A7A04C3851A35D2@DS4PR11MB675443.namprd11.prod.outlook.com>
X-Proofpoint-ORIG-GUID: DSdpvlGsvywRGTlAEtNqnavIlPMNuzch
X-Proofpoint-GUID: DSdpvlGsvywRGTlAEtNqnavIlPMNuzch
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfXxo5hz3ON8B9p
 89HG34XQ9g1tpGx/FYVEi+83qZxqPEQ7VdjvqtGprPt5QeQ6wXQqEj6iFaA9UkPC+LaerNWAfKE
 FWxl31V5iJvBT4OljG1z618FrEQlVNmz55tEC+UrqB0TZBgryom3f87i3OydwzEbQ3fS5RoAiNO
 i8aOny3BHYSQfk/wyyCL+/x6+EeenPFlRE5lIhoJt322cTFgPmzen53tRBilTry7eOridwSNGdl
 WmI0WbuasaOvG+bzL1oFDrLt5V03tgzp+zKt7fC3FbqFKvxL8YdWyrVGx80zxCh1RB1qjdOM8yK
 QELxCMTnTjX3LBG+Nenzn59lBbGRaMysxoD+psrFWbuLVIPWvmcwxZOpMpHZlXsQqSXmnnpyyq+
 EzoKosMgiWpWBMaZ+SX9KVSstGieoAw8SM9p9YMM2FXzR2TPhRnc8G1SEYHhHAJBPd35AlVOsvd
 xVPhff1yToSIwe3KkYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX/kiWeM/ij9zK
 wg49C6094kIxcQ+GV93YK+EhnFtygPOXpbFNGwJ3hoypOdNvAY07WMQovvpwp9iSp0Nbge8pZNq
 8gtqJDIqyk4W+XiToUN+ZRHpyroYjTA=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b245fc4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=p0WdMEafAAAA:8 a=BgUj3acxQKnyfEhIQmMA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170088
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 04:34:14PM +0000, Korenblit, Miriam Rachel wrote:
> The following changes since commit 1dbd188c9fe73f17fb5666b0bcdfddd41379686d:
> 
>   Merge branch 'amlogic-s4-vdec' into 'main' (2026-12-17 02:32:17 +0000)
> 
> are available in the Git repository at:
> 
>   http://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/linux-firmware.git tags/iwlwifi-fw-2026-12-17
> 
> for you to fetch changes up to 5f8f071911125b5c99d2d55bafbaa5e35a46b754:
> 
>   iwlwifi: add Bz/Sc FW for core24.100-32 release (2026-12-17 18:28:09 +0200)
> 
> ----------------------------------------------------------------
> iwlwifi-firmware: Release core 24.100
> 
> Relase core24.100 and update some of the 24.90 images
> 
> ----------------------------------------------------------------
> Miri Korenblit (4):
>       iwlwifi: add Bz/Sc FW for core24.90-45713 release
>       iwlwifi: update ty/So/Ma firmwares for core24.100-32 release
>       iwlwifi: Add Hr/Gf firmware for core24.100-32 release
>       iwlwifi: add Bz/Sc FW for core24.100-32 release

Thanks, merged and pushed out:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1471

-- 
With best wishes
Dmitry
