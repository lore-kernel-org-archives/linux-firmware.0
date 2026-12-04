Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DE9606A322
	for <linux-firmware@archiver.kernel.org>; Fri,  4 Dec 2026 16:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=EmljTC8V;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=F3Lvfwne
Received: by smtp.kernel.org (Postfix)
	id 1F8DF1F00A02; Fri,  4 Dec 2026 16:51:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796403093;
	b=3mBJZ1RQtyp39lJtyuvHSaA4pvq6HpcEfvZkLkuBnSWKcp089t6oI4mLV4EN32zMKr+4
	 wYkjbdOY0OWE+exad/hvpYGYYQ5K8wenCpyGSbZfA/jnkXI1y1yvvZYdZJmWTeSrmE1yG
	 fUyENmAkvTF7cZZz9HB7fYbWGW/UInUwhR/cRCuuKBJj8t4Zzd/65aHtTjpzhDRA+jS99
	 Fi3QJkrnGTgcqC80jRW0QAOS5zVE3riFVxOpMr9OME0NXWRhFwHZN6vBGCePtVfGWMP8k
	 ss/bz02TP5wsqdIvHcfqc1KqAI25KuH44Z8+Q96VRvab/WbL9Hx4BCg4o83mNxRi5Vw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796403093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=3ngxAR7Qk3FrFRVXnLEXBTskA80ozZbcoW3CjjkITmk=;
	b=PXTc4Cu/w79NI3FGdsQVQA45VdPiwnulkjb7lcv/7mxZMb6d4y4IOBfgK6QG1q86ihSO
	 W29akfgfMHOTixFsEHOQVvkMHQ43lk558fnobd+xT9gF5iePWnRQ3Tp0yNURIugq+u8L/
	 +1wcXXo8VcyMKpzKYWWPk/0i/VRY5QCtje/sfoaO86Qmgsp3AJ7sabnU2LBTvbgdJ88r3
	 rO1cI8hqION6cnEDenpGB3Fjoabls8y18U1oSeil1uM0/O/6CNR/gRZMkHi8klN7/r1mA
	 hzHste4w+DjQN1dDvfPpYm24Dl6QAznytc11+k7ADQfZKmuN9M14FmY/gasGwmG9idA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=EmljTC8V;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=F3Lvfwne;
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 44DAF1F00936
	for <linux-firmware@kernel.org>; Fri,  4 Dec 2026 16:51:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=EmljTC8V;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=F3Lvfwne
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 44DAF1F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4GUgVF1695830
	for <linux-firmware@kernel.org>; Fri, 4 Dec 2026 10:51:25 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=3ngxAR7Qk3FrFRVX
	nLEXBTskA80ozZbcoW3CjjkITmk=; b=EmljTC8Vsdacc0GDvqcJ+GBSLWPU8lE+
	//bc8IBTL5/DO43AHNLWkSbfTnhFnzoKlYMrmZ40rWHA4iOznqspSD8CDeuWTe7I
	Z595XXh8FA1TUnPtkOT7i+jiWIK0jt+rgJAz0IyJDR/eM/Ye46E165cS8wI+/Wps
	QLSz7otombX9IPgK8Lf1YE0SOHJ0UMQoYkNc3feSgt2KBVMz1Sk/IPlWsOAyE/0Z
	PCb/mQUdNqhhRZC+tOAVaZ3IOSpuZsDp5m1jBYaD0tT91Tegi5I1lZJLkA8E997V
	XQgHM5NRDOXXD9kQTGqE3PX6/rJ1oADKQxjdKvuT8BRGAnzu+7L8xQ==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11021079.outbound.protection.outlook.com [52.101.52.79])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jbq8s0ugm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-firmware@kernel.org>; Fri, 04 Dec 2026 10:51:25 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LNav/BjfMT0RvyVSbeW8gjQfy+m5HrYm1rJeBdv339+5l7ssroatznCYXpHADMu/GA6tEFoSF6LAtZHThO3TUErK2NPGUyFAc81FS7yuMdph7XNxsyEx6ZcdpIC/g+k3CMyu86/wZcFnLrtm8JLuM6ElG5XIVex0LGWnrPb5+0rP1ftcozjoyv7+i7YLdcOWgLkJPbrSiZo+tQLnR++S2gB1i1dSNbso9zQNDjliSHbBAwXBS7t3fuOXdPGuZ6PWS3rys328Tge9+Jp0aNALHVq2imzORDM15X8VYw5px/ctJ7qmXzcKCU8W/WPEEsLMFI9F87E+vjwGC+xGu7g5Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3ngxAR7Qk3FrFRVXnLEXBTskA80ozZbcoW3CjjkITmk=;
 b=bonuIUvCOPsCuYZ2q7N5rakcSzT9PWo6ZMq1CGnAGOD0a+XbifVsdx+jYjXG1c6FIlHs4L2rvLUYaqDUd5tJiPCR6ds3RANpbZcdQAOT+OlG6yJWM/+LZHiL78VugH6JuRyE62vyJ+WjGiMq/or2bFBqcYtkP5LBfwIlIIXBbkBrIkSDFY4+a7DiK+h+iNETx/KGqYXoiZlcCZ3XlU0H8kpGsi2hrdVRI/gbsFrYDaU0hXYCuylAiPujGQz9gNhya9xdxpXrXPydzKfODoOa08tbrnucyTbdSkvMXK++0gXJHhV3GLelw5kplPZBMUTmGO3kghiDy6YqgCb/8OKKww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3ngxAR7Qk3FrFRVXnLEXBTskA80ozZbcoW3CjjkITmk=;
 b=F3LvfwnesyHikqVTJQePzjxO8jTTsEa9Cg+Gt48M14WwSk6tqmUMS6VbDbp2MXnUtn7WfsUy1LexwiZewHAxzzu/CG9Nqu4Bo73sZ1pGXZrLosG5sw9BpbqFd1pFhsCKU6Nf73D9rjLAaUjvyMAdEMlsIHyP/jDNDS8FpFUkdkM=
Received: from DM6PR05CA0055.namprd05.prod.outlook.com (2603:10b6:5:335::24)
 by DSBPR19MB672698.namprd19.prod.outlook.com (2603:10b6:8:b08::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 16:51:18 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:5:335:cafe::56) by DM6PR05CA0055.outlook.office365.com
 (2603:10b6:5:335::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Fri, 4
 Dec 2026 16:51:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.0
 via Frontend Transport; Fri, 4 Dec 2026 16:51:17 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id A4144406540;
	Fri,  4 Dec 2026 16:51:16 +0000 (UTC)
Received: from [198.61.68.159] (LONNCK4V044.ad.cirrus.com [198.61.68.159])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 8817D82026C;
	Fri,  4 Dec 2026 16:51:16 +0000 (UTC)
Message-ID: <3869d71c-d071-4186-b75c-bad398338679@opensource.cirrus.com>
Date: Fri, 4 Dec 2026 16:51:16 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-firmware@kernel.org
Cc: patches@opensource.cirrus.com
From: Stefan Binding <sbinding@opensource.cirrus.com>
Subject: [PULL v1 linux-firmware] Add CS35L41 firmware support for Lenovo
 Legion 7i 16IAX7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|DSBPR19MB672698:EE_
X-MS-Office365-Filtering-Correlation-Id: ec1b05ae-a3c5-4bd8-62c3-08df5226d107
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|61400799027|23010399003|376014|11063799006|261009223027099003|18002099003|16102099003|56012099006|10067099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	irwQ0+0r5Yk1IfV8tTJCO8ehJX8Y3APxsRrxPewgMhnuiWsZuDFW0cti22BXy64oRzBoq6ZwYhvgGvqw+O6ckhoUD2gQ5s2E4c7iTdroiWG/ahBEid2z/n3PR45O3OPTJkSvEppK5jGCtJI0KaagJjoe45KRYQ+F/E7u9zCWRrJQlhG8K581z+rvx2jw8qdU4HgL/fTGf07sN5iJeaHtYGrRr1AuTTuBbBVhi2PQTtLmxuJo9kZEfBhjoPMMVUoj3IJcL+G/iL0Gd1UVKN82xuEetVxtXySYVzgenU/7tA3otra3ydJ4MSxZ8ohrU5j4td7kFO5y6RTsLYvrmKDfIiR2nlUoqx+8CSVigRb2A2A2GsAycKvN/zEkJJMRtph40m7JKEAID3p5ic8ulC0GL4ha1GnWEl1qpebBw1dQeIYsto/9Px1FlVT8EZYuzsvIzIF+Pr9RumC6eAwQmqAtWtbx4uJ2AnoPYLAnQ4ZNzQS0lvI5D1K1AHEhMUdKfJpuqc/2aqiAVytWDG9oByh3RdQtDnT0xr1c+mzhjgbfqVmp+aDQ4FZDLOAXQi4PYhlUxEg3rLOKJ+Go8hxoSSyvHsdPNE+/tsH4XikWmIByx/f0kWAvGUmSNi0EbTFT8DQpp+DpQ4vkNqOKugwyAl+Z8EYAa1pDuhaayfZ8fwdofd91rGLYO+tAz1O4mBxIlbDoPLi8eGr2ZSb7by2NeCkSyw==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(61400799027)(23010399003)(376014)(11063799006)(261009223027099003)(18002099003)(16102099003)(56012099006)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	o/az/Mdmwg2Jdp6/+EbEUtR+XFyzYmKSUvWdQsBC0Wxq/PBjjncSAY9EGl3Ux+Sqj9mk8B1JpWvFQlE+uzcokMvYdMlrpQrDlaL6bnZt2Jh2FRpQrTXgh8ah/0SEqHtDXhZqXTePTo0U0ygUngFjs5UtphjhNknV5OgKojjI9oaeO96M7tJzunf2E+MABxVveP+wluX32yR9ip3cGRCgeurXjmojfAXbD37TSKJ1ppY3X54qGiEdLGghJ0e7JyRuiljfUgSNtcm6fYtkPsyx6KDkcNd6RpLcGLMzO6eZ7m2qwkDaTfrWgHoWJX4jjNMmoU031qIS0RjZkrW6HnGZBjD+KL/R28gDdkgDMDiufhRoYJdg/u4Rwo1lkkjqHKURBoKgvjlNqTEaVY1ShgfulsdlyCO18Tp6Of8DAXVW1y/Qhoc3cYI8ECuo9UsWYUeO
X-Exchange-RoutingPolicyChecked:
	cWdR0JFNTxwOuDf8hKAh//vLpXacWaL+ISHIFpuUSufABXLn1/YAOMNu18mG48Dx76zW3VRwCLECzPp+olG/tHyFGqzgp0EtVubEKpW/1jqm6lNhym2wdJOFR1HE5LQpKEX7odfxfFuvo6n7EzANArn1bDQ5yW4To/RganqZ49HSD6PBeTWjPTtpnPYBn+jLHDW36rWIPuHJA8a2O6LVkfAqJwUuZL12NiuiAEIK8D1PDVFjr+fZgsxPmK/WKlojbrpRfZai/AoJv0c4AOI00RmKDxWV3ipIvG0gEpK5DJPAxx1ACBBC46bDhWJoFyjaiiJYG0G3vyeSItZjCnrE8w==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:51:17.6735
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ec1b05ae-a3c5-4bd8-62c3-08df5226d107
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSBPR19MB672698
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX+yZsOHeWc1sT
 aZdjFN22mlBGcRSMv/BxdgAHRxDNYZEHldmwmzwuSMvIylPfve2txVBbmz1pvsCEHgf+9KuwNkN
 KuG4WYp7cCqBUB/DYQFZ7IZToCNxc7Ckp0vK17KCkXQ9jFWFu5kmCsTXhaCuiDTW+VnTJqyGh0u
 tjRcn4qMDywgn2bVL83+vEeJ/XoIopNJG0EZuKRdhs+mEUPlNWcACJp4Wbh6IQd795CJgLrPi6M
 bfTBzLEs14uf3/C5G1yzpzyOaHH06++zJYB7Pf+mANPTqZd8ahNQPh5U2Y/fIOLgclsRjcgmtVI
 MRz+h8Seq0jlNeLi+Zy4lvx+f2xwNhHv+s9j/6/m9jOkV9N55USSXKAE4rpXpNCW1Fu1YeX8WYJ
 FGNVy/rFL/F5rrjWT6mRJnkbe/POtB6rI4qZz84E2fj/HmcXg9clUF0ENpA/NuvL3Ns4EP9m87Q
 BU7dvIwf0Io6nRa7y1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX2lBSK7e+liN9
 2inYLt38Ar9Fz3PiLiHUi2FyYiksW+QnJR/3253aQjoM14Ppy1Fj3GpKzORWe+QCH3oPjUBrmuY
 3EKZUcHEVwdTOcQ7PaCTL+au+XUw42w=
X-Authority-Analysis: v=2.4 cv=Y79tIReN c=1 sm=1 tr=0 ts=6b12ef8d cx=c_pps
 a=Lzux+ftsp8NJ2nFuhgYiNA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=NEAV23lmAAAA:8 a=ne4xcSZZHhboVgbUTs8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Rytayx10vVjzymbSWFrrI8ib3zsr-XPf
X-Proofpoint-GUID: Rytayx10vVjzymbSWFrrI8ib3zsr-XPf
X-Proofpoint-Spam-Reason: safe
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

We would like to add firmware files for Cirrus Logic Smart Amp CS35L41 for Lenovo Legion 7i 16IAX7.

Thanks,
Stefan

The following changes since commit e08b01ffbcfea57ec1ce97ed20f11520cc09a906:

  Merge branch 'robot/patch-0-1796367971' into 'main' (2026-12-04 07:09:06 +0000)

are available in the Git repository at:

  https://github.com/CirrusLogic/linux-firmware/ 20261204-cs35l41

for you to fetch changes up to 5a6f1f8e8ca7558fc99fa240b58cbb0dd79b94c5:

  cirrus: cs35l41: Add firmware and tuning for Lenovo Legion 7i 16IAX7 (2026-12-04 16:46:29 +0000)

----------------------------------------------------------------
Stefan Binding (1):
      cirrus: cs35l41: Add firmware and tuning for Lenovo Legion 7i 16IAX7

 WHENCE                                       |   3 +++
 cirrus/cs35l41-dsp1-spk-prot-17aa3874-l0.bin | Bin 0 -> 4660 bytes
 cirrus/cs35l41-dsp1-spk-prot-17aa3874-r0.bin | Bin 0 -> 4664 bytes
 3 files changed, 3 insertions(+)
 create mode 100644 cirrus/cs35l41-dsp1-spk-prot-17aa3874-l0.bin
 create mode 100644 cirrus/cs35l41-dsp1-spk-prot-17aa3874-r0.bin

