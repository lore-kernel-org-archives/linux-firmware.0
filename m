Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF81606A32C
	for <linux-firmware@archiver.kernel.org>; Fri, 18 Dec 2026 04:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCZoPEIq;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8xqhb2J
Received: by smtp.kernel.org (Postfix)
	id 70D331F000DA; Fri, 18 Dec 2026 04:10:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797567019;
	b=wdYtyVY34dsyMYth08DwZZS+CU0pLDD2X/0LYnTOoa9w9bKxa7Hjcu6zC4ABDYC7amPq
	 9YwhHgAZNJA3zcmpachuHYhsA/Mvwf3Pt71uzv2xRVB0llSXn6zofwMhbMQNPNGGIcyEk
	 yWATO6n6T46BZYeezhcsoJhnUmvukj/93p7dZofmq2WPHAd9Mdr/QYd3gYpFMxfj4j2es
	 nG6nqOCH5EVGmNG7vmtyAQF2KNFNrAemZMoEALenKxu9FfhinkXxV0QHjtIef/yOv37VP
	 UPnIqzV2N8lnSG2Gi03pwRVK6arycRwMEvjJ+eWiSTjs4ouNyAAn9dmSziaUeXfg24w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797567019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HjsNy+e+OOO9zdZA4VPVjt8nNyLue7Gf4/ioRPGsLuQ=;
	b=H1W6hmeHxE7iG5pCnl1qg+RPiYRzFdWdC1DGQPJ6iaBvbVGjsdmGaLDk6c8JLoFRcKcp
	 R/AWUc5BmnrwR6qxLVM/HEY/Z9u0UZGKh8u+Vd6uOdtt+cNxyo67J4Y5vAX+mMdTcVJEL
	 W7bMnsmIu19Plrfi/TBHlw6ZA5X6LiznCzvPFLyVbRP9gz9qaTlUSRuaoeY2EJCtB4ghH
	 fCcCqX2KXo/g7CxfwjYeccxMC8Lgr+/b0s+ojBX5yEi4McpK1B1xR6p+8n2gaaAYmWdS5
	 eGA7VY8dj7I1sJi9viR7k3Fjf8YhELyzzco/A+dJCOWeDPkIJRiHL80GElXHwuhffeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCZoPEIq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8xqhb2J;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B22AA1F000D9
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 04:10:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCZoPEIq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8xqhb2J
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B22AA1F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3ba3S1483838
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 04:10:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HjsNy+e+OOO
	9zdZA4VPVjt8nNyLue7Gf4/ioRPGsLuQ=; b=lCZoPEIqiFlrhI9nJBn/T8AfAew
	zZ1kDj97R8JIr52AHaCdQWkc+8ybUx0pd1bBeBOs5/x43q27M5PSN8dg5UZvmOz1
	4B8+flJ9qO5pLP5PBuxBlE2wODK08CMJRyTL9egd9hFMyDp673w5zOYzt9PGb/fk
	tNpzBIMjRpPJg0FFffvW6edpoZQSR9bBBL3Y9LIPaISQ7MkxFyInvwFqCVKsN9am
	RGWd43b0utgPw/PK2YyMZrVaY84FWMZT4W9NLl1tLC/l8oH1L6sJuIiLKDn8uN/J
	EcNZv/w7vetsVkTis6xxGq32VsSAbd4/kjlXpFZhc1whd66qmdPNenn5CXQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a9pha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Fri, 18 Dec 2026 04:10:17 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so1802572eec.1
        for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 20:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797567016; x=1798171816; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HjsNy+e+OOO9zdZA4VPVjt8nNyLue7Gf4/ioRPGsLuQ=;
        b=S8xqhb2J0ZKX4xM22CQBYtGPYktljab8qee8L2RSKsysKZiPugQz50R8ZqTDcDiFNV
         vPQb8pbQ9pNvGYDe3uG0htntfEm29CmZovsgJpNHLiVZ+U/NIogmPed77v+B3JmQ8xqF
         fNfrsKz+G8Qnc16RSRqu3MoWVinn1vSHNF7S9JXXSXKXN39GJ+MDDGWuGDve4rArILx4
         YR7XWFNA96PS/98Y0+5C4gorqmgkWIVNSVSZBcnptG8JFrnoAMmu7afBeMxgMIAsr6K9
         tefEP6BNSEZFyjC/b2oyIp++lS8nLYJ9jR+iNvrtCmFzI9CZ39ftaQvrch7i5VNGsLi/
         wQUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567016; x=1798171816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HjsNy+e+OOO9zdZA4VPVjt8nNyLue7Gf4/ioRPGsLuQ=;
        b=dQZusafflhK3w1G+873npmLPz+xcw/8bGQ1gL+vrXFMy4QgurjjqE4kiiv6+oEwWmJ
         9Jo+B+gPTi7HoZDigL+8rgcLTlnwaXQ+Ds6ID5iLuv5JLFffn2oca0RXei3/WKOgrQDf
         eNGvM+mJPL6LwMNFM0xSqopRl32S0YZtDmxhP9tKcB+6dyhzHkZ2LK8T+kLdZe/KTqPM
         H9dRooemvm7lJQfyg/SEFvqbS1FZZxVJAdDbs2zwRLwJMkyql2u5NK9tP35ymyhwXP2j
         dcs5x8eo0oI8cC+GNQOc3QNSzYDwwJBrXAG7tbwORkjfqDVcZXpeXqWQDQH1t8OYdF7W
         DFGg==
X-Gm-Message-State: AB4q+uH1dQCdTQR6z7vHRKTVUMFAQwQ+Yp+rf/mlPpZxRZSotIE1z0AD
	F0RkIppU0m9ZtzZN8AI2CrRm4ZaHTwB03SU+sCRukzJ7LRh/B8TsApsOgimGrO+/DLLxh7knCyB
	OgwiSBF8fQYNqrBpV1GASpKYi4p3ejyV4kXBwdB7HNrobtgk4NXctidYXRsf2Y/JzqjkaJHw/ng
	==
X-Gm-Gg: AZFdTZfbwuFXHajf9yB15XjcWgJlCG52wI+D6XYsXu7sJH5LS0JlTTZil8c4nWDbwi1
	v5npLzaxWDA6Md0F6CYhVyJQTiQPI1XYcknefbV+SGikHEZZi1tLRcYa2lsSgdvU9zS7Jp+jN1s
	5w2zlXRQNuwwWFWBzrACMu2t9bqnmW1Cy4/ig17A7ird/qklgMHMZsdAsmOq732/oVsdcs/xFXw
	0+SB9g1UsACo8JxSkkIUgxr+euPuHRVp80d1J7zNdNVr6+AlYc/7whGcP0ssi5AtRREIN4q4UFT
	1LpRn7J9WaE1CrH34/yCAtt0kqMD6hVgpLUOskyzhUvm2qrbr9IZkGAyfFHbDLkwmmES+OHH9t7
	UBBdLI4dkQ2x/xHOPpIH8OPr19eNd3ZCL0g+B1oEvUVwYnKxsfM3Q4jwMgm8WB59XFdt5zpZr3z
	9ibcGLbOGKGXTa9KT7XyzzHC72nveXrQa6k1ZD+VZDiWiEBuB+VnUS6vx2hSIqsEq/QZqp8JtXX
	0w6fAlQosfVTBPcw0nYMuPFwA==
X-Received: by 2002:a05:7300:cb82:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a84d788c6mr987246eec.16.1797567016288;
        Thu, 17 Dec 2026 20:10:16 -0800 (PST)
X-Received: by 2002:a05:7300:cb82:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a84d788c6mr987213eec.16.1797567015576;
        Thu, 17 Dec 2026 20:10:15 -0800 (PST)
Received: from craign2-mac.qualcomm.com (2wwdjfg1zthr1x8sm99l.ipv6.originbroadband.com.au. [2401:d006:cb06:da00:bcee:2b04:4927:64c7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm20037413eec.2.2026.12.17.20.10.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 20:10:14 -0800 (PST)
From: Craig Northway <craig.northway@oss.qualcomm.com>
To: linux-firmware@kernel.org
Cc: craig.northway@oss.qualcomm.com, nbobba@qti.qualcomm.com
Subject: [PATCH v2 0/1] qcom: Relicense Maili firmware under LICENSE.qcom-3
Date: Fri, 18 Dec 2026 14:09:59 +1000
Message-ID: <20261218041000.79241-1-craig.northway@oss.qualcomm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218034530.38799-1-craig.northway@oss.qualcomm.com>
References: <20261218034530.38799-1-craig.northway@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24b229 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=F8zQdZLZdRYUYzU1VKoA:9
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfX4PINeEXO00/e
 ob25vpn89TAO7d/uHP8NHyUE5Z1EGsDqUL0/NS3NIbLMo4udpuotVZffXZOExJHAAsbNxY+uY88
 Y///8bdhhnbeWjLWqRNAbEhbzy4C49o=
X-Proofpoint-GUID: XYj19ZILTeiQ-2-qib0dqfeg4tYDjdJ5
X-Proofpoint-ORIG-GUID: XYj19ZILTeiQ-2-qib0dqfeg4tYDjdJ5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfX77yBwzyjBPB5
 J0K5fjkcbXryAewqp5oZPiW8WzZ5++MvtfzrzYnTHQPgERBwmqUSoIy2lgcTwP4FWVo9A4ci+Ug
 Q54toyLqsiN5kVqJd4e8fmWmYjIsys3oyh1FS4V2+4gY9TKmOvY0XgrjjXj6O/CcaqKIJQ4mwB1
 bwdHQjot0tml/3/899jRzvNCBsQuaIeLWigpMn9JueThb54TdKK/dGQb0+OHJ+jyYbcjJWMxdXC
 rH8Ggc/Cx3ci0DbbBTV/cUcVh7xCbYGcJ02+a78vlmDFnEq2a4gFpLwc6F4u2T8/NPq8iVU1/NZ
 rqAVfwPVhbC/GdSPgU8/1ZTAkYd34PKGmLXcOiBwAUMBXDkNdldGWj+IXRf7lAY80YxfCw5yREl
 h8Dk7sb/7Cocw706islJ7DQj0Eg1Rsx4l6yCpVHimm7O7qL4/nTRGi/bGNVU5wWTL3a+4xD6mWt
 RcgKr44vf+6uL7YspAA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180016
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Changes in v2:
- Rebased onto upstream main after the December 17, 2026
  drop-qcom-json merge.
- Corrected the scope to the two remaining Maili ADSP .mbn files and
  removed references to JSON sidecars.

The two remaining Maili ADSP firmware files have the same HAWI Version
metadata as the Hawi ADSP firmware relicensed in the original
LICENSE.qcom-3 change. They should have been included in that change.

This update changes only WHENCE licensing metadata. No firmware
payload binary is modified.

Validation: make check passed.

Thanks,
Craig Northway <craig.northway@oss.qualcomm.com>

Craig Northway (1):
  qcom: Relicense Maili firmware under LICENSE.qcom-3

 WHENCE | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.50.1 (Apple Git-155)
