Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7399B606A31D
	for <linux-firmware@archiver.kernel.org>; Tue,  8 Dec 2026 11:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l63nena9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EiW8aVcT
Received: by smtp.kernel.org (Postfix)
	id 6F7131F00936; Tue,  8 Dec 2026 11:53:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796730827;
	b=GRZfUSH0JlCFWyCj1M9oh0WsjjcOr3pU8DhmWtJ48FvBHIaIo0PGiJtHa5EQ1aHF3GCp
	 NEU0MQvjZ/lXDzVaphZMTaNRrV6TpwufQBd58EPgGmWHHcu0b/UCC9sd2ANaw2LS+jDXv
	 PJ0x13hYW4pcYCIkzZcF4gv9qP0qvxLLuim9q7LpvoKaxkBJnEMKVGfIbuZBDPWRejjiJ
	 0FbaoMgZFr4QnX5rc40qIPjvJ5Tkp/0nQ+a9see+lf1LzXfK6yuW4/+R8A6OSu/TUkxbc
	 FfDbgvxkxjwSG/WSr4MPv9p1irtFAK8PcHWgMhltd5xZJ2r4O5XfDvDKnjRoFVkoPxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796730827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KTcL9pW9YfFP4GVODegyw6cf3oTk1nsxh9HfAKYOaNE=;
	b=1EGHj91LY68JwH4P+JDZuayPqjMDu5iAXpE1u3TWR2dpUPXpnFvELlRZaK0JXMC4mdYB
	 tfgY0l75/RPkeAknGcljULarvSsOJgZHbztFz0i6AE90pqPYu1SoivP6XsU+UveR2YSJp
	 COBV9AbZIUT0qTknTXgwb0/udfy1N7eand7HAzSPP/6VR1UvZs231T+ru8ZF9EcgcKWXD
	 cyZ8xHxcT3rR06NIB7ye2RoPqq+jE2rzB3YNX9McViTG8vA+RGONiaxWW/rmVbWSVcyza
	 S4Xc7T/y4ytfRfETd26J21svkEznJNGWOcfjDo1K+1UloP1GV3YUfPibMrBOvUIA2LQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l63nena9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EiW8aVcT;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC0201F0092B
	for <linux-firmware@kernel.org>; Tue,  8 Dec 2026 11:53:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l63nena9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EiW8aVcT
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org CC0201F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQihF3421715
	for <linux-firmware@kernel.org>; Tue, 8 Dec 2026 11:53:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KTcL9pW9YfFP4GVODegyw6
	cf3oTk1nsxh9HfAKYOaNE=; b=l63nena9NPxQGYLDyFDafg+KHsJMwwg4gvPoYO
	1Ks/M70sosX+7mTzVkUBuql777uiRRqPCa23AN6sPiWq7niPZs2+XX4T7DG+9UZS
	r27moP9pGdG87fbsy3p5u1frwUZUJztP28mArnhzWjMqIHdcZslpAip/Vvr0uGo3
	sq/lP5yIqm01IRZhEDg3IUP7XW36e7yYA4k+NMH5pnay0Ruxw0wOI8jZkEzbfJfb
	nPHvoWb9kwLTKwGJjlFq5/PQznv2KzoUNwD3nMW8zuh/87FEhP39DyeZj4+q3aV/
	TQl8R72G7EiO3E7J5rnFDv5xy0aS25JpFBjN5lxWsqUrKNlw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hmaxjq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Tue, 08 Dec 2026 11:53:45 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso3881184a91.2
        for <linux-firmware@kernel.org>; Tue, 08 Dec 2026 03:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796730824; x=1797335624; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KTcL9pW9YfFP4GVODegyw6cf3oTk1nsxh9HfAKYOaNE=;
        b=EiW8aVcTuyAtd4PsAZPHtd//HGb5qsYEcuzTbsrKMRHGKY4L057RAuP20GA9x5sAk6
         NJQdsmU2OQ8kO8UrEtt1YeARefH4w3cbVw59myT1Hjr+kqrNZZLv+l4O/D48jNHK6iZz
         pB4LYxFXKjVjN6X5VzMrWpeBYB2f7uXcRe3VMB+C7/1DvX1YODZh9KwgjmKK+OrwRrWA
         /9nbcu6iMElwYUI1kk2RZp55/vgW1X8ocxQOExpiCLixZb8BuE6gt8A8pe/aoswRD0ol
         dbIP05s+OOViQLO+63Bcxt6OVHtL36+jfw3W2h3YSWsdc6wbSdSy84AH+ePL4NY4HUgL
         QXgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730824; x=1797335624;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KTcL9pW9YfFP4GVODegyw6cf3oTk1nsxh9HfAKYOaNE=;
        b=Bfw/3txwAsCQARNZkM78oh/aFOhIzwo6OWkefbmA6uNgkScpiIpXClM5b8Mw2u3Udd
         MjY9//KQtyO6/eEZcEySfn823pusIneCGEd4Xs/yIvDPeJWOmrf0wManXHSzffjGQrpx
         feWyBVUIbsRjd7xo2qt/O+2GAcQLu5xOVD1GLYH9+yaKa3hDtDCTaJnnyLf2VSt6HGdM
         0Xbr+mNUVhcuMAdZocOOhRDiOR2wtWeYbjG1oPnJt3uM2SVdQSMVzzHNHmdJ5i6yC07b
         ECEjbLdAghuk+VGLuVp/CjUDpOtxl8/yZapPUmlwgjEFYTDpR6m3e3Y9QP9CwtA+5K+a
         X1IA==
X-Gm-Message-State: AB4q+uEvUL8iD56rgCGnvkJNkVYCy2Dc+lUf4lvsrMAWotXPNksrKM2l
	wqhTNVPglU5gRl7E4/G0E/j/RjoCx3VibquWWt4bf5ekpBMZ8uhJF17nYpV3Ybo2B3uy3HTZNBW
	mdBCkkCZz8u0XVtA3kGFHMbaJ2/WqQdSFfACFs1J6Ejo9db7K60R09PImgxNH133liq91CAU=
X-Gm-Gg: AZFdTZcwFrW35rJzbIp/lbzCHwKs3089kEfr3y5iZ4Ly+8EmcgIkc2YYG39brZfxtfu
	jnt9YCsucIXVZ+/QShIwq+5fhDEb6ab6xIU3q0GVw9yhQiOPuI53aJzxsgHrQKuwejjtdv49r6Z
	D+XHgCo/CJNq8HT8Ns5dYA9EgaBClhlMVwkU+W7udd5qK/9W8Qg2fl6f3ZYn8iR9YtsI+7pOfsW
	pX1FCJ135dD3r79nZdRzNrMs3Ke8eO8vABvBDj5KprnSrII8JcR5Tnc+fJwEMZN5Pfdq6MMbsts
	O45b6g9x2dXiHCKQTS5GC1cXCK6dmogdWuyFBBy6A/pyjNYF62qfdVMdbvkjnFdpEWVb7MHy2eT
	4+g55HeUZmQLLwnrWJDE+GW0IJcPEkyvoZamadMK4o75WI9gA17t35i9FKDXCHVUhJV1tj21AaJ
	Q=
X-Received: by 2002:a17:90b:2742:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b5e0539de3mr12060128a91.5.1796730824283;
        Tue, 08 Dec 2026 03:53:44 -0800 (PST)
X-Received: by 2002:a17:90b:2742:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b5e0539de3mr12060111a91.5.1796730823790;
        Tue, 08 Dec 2026 03:53:43 -0800 (PST)
Received: from [10.239.97.158] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f163ab0sm1475464a91.0.2026.12.08.03.53.42
        for <linux-firmware@kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:53:43 -0800 (PST)
Message-ID: <25dd92ae-70a6-4bf4-a6d1-f76585d96766@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 19:53:38 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-firmware@kernel.org
From: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: qca: Update Bluetooth WCN6750 1.1.3-00106 firmware to 1.1.3-00107
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17efc9 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=NEAV23lmAAAA:8 a=0_Vc8yzeZ5X3Y8HvypsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfX5vPAc4AezbM0
 q6sBmoC9nYSRw17E4Oca3roxQJ0rJgQzLtOR3kKyit48WKF3xCQ71Aae3iFs6kHgHKTcnNEFzTM
 7GxBIFzh9Pmo+at1S07JxpyrKYcz5Kg=
X-Proofpoint-GUID: sR8abJvDXc7v1chNtJYmaYRB32yVTIDp
X-Proofpoint-ORIG-GUID: sR8abJvDXc7v1chNtJYmaYRB32yVTIDp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfX95zjEcHD4kAJ
 8cOKT2ip2POIP8vz+hzlcJdtyAN4/Sku1ZBDQuVxh8Az/aTs1sxJdO2zTFpTEuADzZXWDJE6dyf
 lin2/l5wvKBya1Km6NW1p5fFYi2Bs2fFckQLQ6g6Ga0Gjnq6s34zR3ALJv+MOwCg26J8JXJy2c7
 Orpx2w0tkS44sxnaH9KNX8opGUBH/VxjjxBnCSCBsQWGE2omQuE/ABruQ6tCsoAdjclKhmdO/QE
 gGy97NvBqbEdx3XdDW97pZZjC7Ozczb+EwX06ICfvWTMNieD/CjStMdeVXI061OjyKs1YWVxSY8
 DJVLkY5zfFwuA3Cd1HgNOOt00Pco26Rp0CV4X/u0Qxnb+ea+6vYNyGQBZUq39Ha0MyzBP5ZPXt5
 JrgNxiR4sW3KDVUqTATbyK+WNAoJYOE3U5OLCwT+w/lQxq0La7Euv2rp70QkYqNP2KyIyl3zdcp
 KKiK/FM0nPqTvJ9u/aw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080040
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi linux-firmware maintainers,


Here's a pull request for btqca bluetooth driver. Please let me know if 
you have any problems.

The following changes since commit c756c4124c9e8c2483b6c07994af6a4199651392:

   qca: Update Bluetooth WCN6750 1.1.3-00106 firmware to 1.1.3-00107 
(2026-12-08 19:46:53 +0800)

are available in the Git repository at:

   https://github.com/shuaz-shuai/btfw_repo.git main

for you to fetch changes up to c756c4124c9e8c2483b6c07994af6a4199651392:

   qca: Update Bluetooth WCN6750 1.1.3-00106 firmware to 1.1.3-00107 
(2026-12-08 19:46:53 +0800)

----------------------------------------------------------------

