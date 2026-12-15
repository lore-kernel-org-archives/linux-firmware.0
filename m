Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BB2606A31D
	for <linux-firmware@archiver.kernel.org>; Tue, 15 Dec 2026 09:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mCrWb5Lx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tqbky8Pe
Received: by smtp.kernel.org (Postfix)
	id 51DA71F01569; Tue, 15 Dec 2026 09:17:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1797326237;
	b=BEhJGfR3ZfrHL7/ez+gamPLMBHEhZGWbzoQVmMDoximvkmslg4615H7j1soXfmh/2ONY
	 NFIJP9n7rGojvyyN3GiB50dYKkJamzvHwEqe25K5y7dDG4rGi+WRjhge5i6n6iei2fOCD
	 OkpAW/5ECCwk8Z+j9wRNJh2e3lBe89zv5fDt+dthG3q7E7f+s9h55/DJ9voJVvt/snbCi
	 50vezEauLmKSwl2eXHRHoX1i1HIr4WMdZM/EMv0czyLHNP2MFMqxC6XXSZNciW+KcTTTd
	 BUrF2xCJAZqbbox0VWqwzKs/LoDzxAGgBt8211+Fma23FsfwhO2EziQkYlHhF8RH+uA==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797326237;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rqZtn376Y4ERZKJGOgWI6B4k+R3HwIeVgx+LO+rwuuM=;
	b=aErR96n5iOpqKQtBNhm1Q/VX67EWfVzUMdt5cVXzz0KICytPhB1XM+zgMtRD4zFolYjb
	 QGxXmQZqhI/dIxMmeHDY+CNh+NdsShEe8BqUY9t1OOUKPNeglID79ChDMHykY8kjJO9s8
	 JKuw7Lz6v0A2s14lMa7hvU+rR38xEP4fvNCd9JDEPRcbyGL2MJC04ZGWw35+t85DjTITo
	 Ab0Uk7T7v9wEcTKQ3DQB/2dzriZWG3J3dpyrelZ/WPm/+WQKRZGTO6JxuvKFjro7Icx6C
	 sGqQy+ZbBAb35rWt2kDys3zVZx5FgOn7b6zEcRpg9MxOejJMYRUGyQki9AJszZFjUrA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mCrWb5Lx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tqbky8Pe;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3BFE21F01568
	for <linux-firmware@kernel.org>; Tue, 15 Dec 2026 09:17:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mCrWb5Lx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tqbky8Pe
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 3BFE21F01568
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF96C3v2763029
	for <linux-firmware@kernel.org>; Tue, 15 Dec 2026 09:17:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rqZtn376Y4ERZKJGOgWI6B4k
	+R3HwIeVgx+LO+rwuuM=; b=mCrWb5LxjaGnq+7Mn+nHkWR4IINcdMWvi0mAAudE
	rGGo7By5nU1zjDKTJhUg8qzw+rHKfhAoBz+Okd9V8DLxRtAh/Hbisl6EKFPpn24f
	vapx0GmEJ/GTXo0lRo8LFwFVdELYZAHClZFJFbCoO8SFdS4MGAilYyHGpEx9V33Y
	ANDZAgodxkujxjjLD4fW568pww/sIAPP3yZDSgglA3qkQO4cTVCHrOCw+ibOkEmi
	3BdLWHoxHTQaBL1GtCMIPE1lGzjXhuMJg2ThvVd1nJJrwxqzGNMHvDA3Gh4fMpYh
	4mWKh0Euurvb9rrrbjxrT9lit3fE1ixFPLTT5mQQGrLLsQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sady3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Tue, 15 Dec 2026 09:17:15 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so465708a91.3
        for <linux-firmware@kernel.org>; Tue, 15 Dec 2026 01:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797326234; cv=none;
        d=google.com; s=arc-20260327;
        b=HPoBzNgMQ9p8KkF6qT+6d0i2bbkPtQnNfwQrPV5mcuscxXZwc+lBqGSf2iEuYuIxIi
         w/PvQOKvTCc4X1zzOmKQ8kfHnazr9/w4bAvdA7Eu5Z+W3gc0MDjFiIp/rKaBDQNOd51e
         +4FjCsXhe4jcMfXz3DYMc5I2TPmV/+0b3CbOoOvLBdyUMRwyQoNHsGByFu5CO74AQgBj
         y0K+V1pBgWkE1TnkL6Ps3GkQA2pgpLo3o+vAupxsg7PNCZ9ng5Lzs5CH7nMXjihhdeYS
         URCpR4lMgojsWNl4EdOrnOKKm2ExUPvlaKv5Nb9bzXb0Qtd5OeAOeweyrq0Rj9IxMWl1
         4Ziw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rqZtn376Y4ERZKJGOgWI6B4k+R3HwIeVgx+LO+rwuuM=;
        fh=xsy9Cb9oJw47vgC3PW/eacpE6w+i25dg6XokyqgnXQo=;
        b=idczKRJOdLJaKuDUZVzyrw3CUwRpopqlPGwn8OTVtWR8qDuvn9/tB/eOBoSRE7o60B
         mx7XvedLIFRgmjf4PJ1R2qfr8A1CrXTE4Bgt6P2VDrET8CEfHYnmXOf8j9RnlrLEmtje
         vBP/Ps5j8udY+nTl5oUCh8dVhKdOPdc+MoO8izlkJDHrHr4ZWnHkNih28mZT9KgixWXC
         kA1cWEJvXTrlQsaCZKHkXfbMkg518BjlDOJdMQAmnjnRh7g5e+f6yX5ijjRSLKQf2rgL
         SngexPFFNrAv3V0VNSebod8oJIZ0XLjNrtIzwoCCGK48kWtGzM4LsUeA06vS4MkBWzoI
         yyFg==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326234; x=1797931034; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rqZtn376Y4ERZKJGOgWI6B4k+R3HwIeVgx+LO+rwuuM=;
        b=Tqbky8PehhKL+AqhY9Wq0cFwZ2DvwimVd1wnV2Jf4+29oSDpMNq0lUqsfCYt99sg7T
         wF1/Kycy6VGUL6yos/1mUqGFGd3SViCkGEONVvve4/xF9FOHa8V6YhtO9K2/cofhPW0h
         JGB+6xYVmPSzuOC6ifa5EJiy8mhsPrv51I9N3a5f0+SpjE1pDoYFXKWBqeu6RDHvsFE1
         DfZyMPGdqjbYOWGghV8kLOUTr/MtIMvpV7R+UXBiUvH7UWlzAFOw7mGlo7tUvydQcxBD
         SDCGsf022qw+uMkn/BVRssfyAiwOqahY4pg+Oj/120fhFGdhGoGlglgjNoKOdTlbC9VP
         Tw0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326234; x=1797931034;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rqZtn376Y4ERZKJGOgWI6B4k+R3HwIeVgx+LO+rwuuM=;
        b=CaDCK1WYvsw3USTf71YgT42pQkoA3HT/JC1VVPvAtgnm8e2ypQVu2M4Fmms14c8lmp
         jV3c12nXuqa4dAgoanXQ+KaEBEJXRhVZEtGo4EzfutqtmmIYT8RM0y9XVlMDVNrHt0If
         cpwYlGhqjkY2hLFEr4ocAFVhitdWFWRCFf6K58LYunNbPyppGqT3fGWAzOJ1YTIyXJF3
         +i+OdPLTtHZHLI8ZpO5B/ffGywpFMTpofEt/wTgs8VM+4rkbYQOO1euEP5LVXbNV2XNe
         BUSQpTlXG04ffxmzobuSqetPhlnzrJzrdtj87Xnkp9e3K5VwFVA11A0cg6gCDQBpBrRn
         EbAA==
X-Gm-Message-State: AB4q+uExUozvF0y4z9Pv7svNEBDkHKDAKkQesJkeOhSgQq+8unoOtmIf
	0A3JnIRrYvtarCHQIAXnMJqhkx+B7rNzgyZaaVjAA/AQ6GIWgE8qUId/HXhflThblV6icpEITRF
	e6njyOasMgZ109p7mWCaSfczWxAJMST941kcCGvbXaexCo6YokWVTTP6vW/3K6Ft8uM1sWsSGV8
	zoh7k8cY8q6r2bjM+lUepMgYOmEwxfBhRngRu/Gw==
X-Gm-Gg: AZFdTZd/QMQSKJIG3LUN1ehJXGtnOabl7Pbi1s5NRW1ZAGasMVZSGzhRlpDvKs9s/D2
	eVoMAZvmCtnnRb+Xjw11gsGbQGMauprLUoOkwtW7tzlZ/M+EdGeA8F0ewz4yGRUlFqe/B6rRjNk
	6BBKHeW9V4laxi+6nMMoLbeciCCnj/pWInG1xP5yq9G29wfEupRZT7nWOjrL/iSKhsEsb89k+vc
	N1ctN2+MQ==
X-Received: by 2002:a17:90b:3b48:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b9314c28d8mr1426237a91.40.1797326234150;
        Tue, 15 Dec 2026 01:17:14 -0800 (PST)
X-Received: by 2002:a17:90b:3b48:b0:3a4:9dd7:296f with SMTP id
 98e67ed59e1d1-3b9314c28d8mr1426211a91.40.1797326233515; Tue, 15 Dec 2026
 01:17:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <25dd92ae-70a6-4bf4-a6d1-f76585d96766@oss.qualcomm.com> <d7e8fe4e-6ca1-4c2e-b4c9-536b77588483@oss.qualcomm.com>
In-Reply-To: <d7e8fe4e-6ca1-4c2e-b4c9-536b77588483@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:17:01 +0200
X-Gm-Features: Aa3M54p6pvSb6Lt5F8NMW4X_c4Y0tGGzAAA7a0q9NaOKDMWamYt_KkMuci2ZUK0
Message-ID: <CAO9ioeWfQzs5-pWEw2HYTfFQR7tvzRoB-tvmotmz5Wwga=uirA@mail.gmail.com>
Subject: Re: qca: Update Bluetooth WCN6750 1.1.3-00106 firmware to 1.1.3-00107
To: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Cc: linux-firmware@kernel.org, Cheng Jiang <cheng.jiang@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX2N1K4oFKFJso
 PBKyh688/xM2V/szB1ik9z2uuKAzgKRHgNW24Nwz7IClgkx7Gjn9oU3qFm5+Z0USSGWhAq32Dwd
 jqqrzzSUcFox6W3yyUfU6w7isjj7kOI=
X-Proofpoint-GUID: 2qyBIOoMtTJVywQaeYwXJlictA3edRAe
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21059b cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=NEAV23lmAAAA:8 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8
 a=VCU0oyGlfDZUYiRd36UA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 2qyBIOoMtTJVywQaeYwXJlictA3edRAe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX5OZ9T/9+fkBs
 GOWi5DQzKJvdmdgcP0y15FjWmPdp6zxDGoUXLsvgA/SEagRFVR7IhvsTcR+CqBcd+ftbufLG6pI
 0vgsD6e5qDpXfBcWPRdpXU7gdaIIaxQMHTBv7WghuMOO86p71cDNbalTYyu9ab/C3dv+CBMsgSv
 zWnQ47pysgSJqv2UuGwBab25qqpLx7D/HV04y8d3oP4hq36dw9Gye2DWrvKunOVhBD98QUa8qJZ
 1Y7DsFGNbrf3kaCH04bNCRUFJ0iMzp5/JVl2TyD1te44z7WoPKUy4Ab2VrpCdS99gRog86Bq66+
 k1eUqXLkFcaVMPeshZ5FwWSiMXu2BOE7+WOb1e6ha01dff+emBMAe5KnUAuFOcZ/3TytHhCmvj5
 ZjybHZ8MpXodzyds+g/CFl9YAPTymLv9/tMfLdq97/feuU95c91upUhuUftvMXN9JUSa6eFGjl3
 D2fRkuuzOuI8Th4QXsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 12:07, Shuai Zhang <shuai.zhang@oss.qualcomm.com> wrote:
>
> Hi maintainers,
>
> On 12/8/2026 7:53 PM, Shuai Zhang wrote:
> > Hi linux-firmware maintainers,
> >
> >
> > Here's a pull request for btqca bluetooth driver. Please let me know
> > if you have any problems.
> >
> > The following changes since commit
> > c756c4124c9e8c2483b6c07994af6a4199651392:
> >
> >   qca: Update Bluetooth WCN6750 1.1.3-00106 firmware to 1.1.3-00107
> > (2026-12-08 19:46:53 +0800)
> >
> > are available in the Git repository at:
> >
> >   https://github.com/shuaz-shuai/btfw_repo.git main
> >
> > for you to fetch changes up to c756c4124c9e8c2483b6c07994af6a4199651392:
> >
> >   qca: Update Bluetooth WCN6750 1.1.3-00106 firmware to 1.1.3-00107
> > (2026-12-08 19:46:53 +0800)
> >
> > ----------------------------------------------------------------
> >
>
> Just following up to see if there are any updates on this.

It seems it got missed because of the mailing list outage. It's merged
and pushed out now:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1458

BTW, in future please consider adding a changelog for the firmware upgrades.

>
> Thanks,
> Shuai
>
>


-- 
With best wishes
Dmitry
