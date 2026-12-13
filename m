Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0A3606A32C
	for <linux-firmware@archiver.kernel.org>; Sun, 13 Dec 2026 17:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DN8tGpzd
Received: by smtp.kernel.org (Postfix)
	id A6BAC1F01563; Sun, 13 Dec 2026 17:12:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.11
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1797181933;
	b=NwIsLuKOGj/7kLD/5DJMlaqO56I8gx2jrU3DSETdm0YDgbhrKhfzvBlW6FSDkUbVUNBW
	 iV2/hla40jbFhjPEi/x4OeZtnfHcXvvlDnbe75uScs6RX6LSKwZOgRmx3JdSeuWnLzcKw
	 6KD0+1XsVM2H/k3Ni6OA1ENZMEh+1TzjqLMPDSbBAi7WUDdKAsxxAdUrBaPHeEaZYqiFZ
	 ffrrl3gYOHkRSY6GDEIeqIChLatARga1dGpp8pFNYdLtw8Q3/aikula5KZEkDLonIpXz+
	 KfE9UFWdqoUtEKBGArHuITsx7GZOdziwQVhjtComJzdiVDtriKn3E60qg5Iwn1nZ5hQ==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797181933;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4gKke9ZMXqYWbX03DL+1JRLz575DK211LFUodT56XVM=;
	b=WtbT2jf3EUMLmJYnCaefGdImYfGP0PthvZEntk+L1/dZVJnsW8aCwuDWL/NW2rQdq/DP
	 1D6f52Qtlntx7blMvctYc2svlRKdfQlQuMZDTqcEhMowzXa5RTZ86duOR//Fqr1faMxX+
	 WtymhGZGdfzM1Um4eBuk20E690VVZxTvsMFDZdtR4RyFeoaq+yrcXEfStMQSQ5JJxLvOa
	 /OOFlBe5ZfEGbbVVJsZ4nPSBWkXRJEZsbppORvO5EVPgKR1OPNpbed1swxdcimZoY3MUK
	 74OTRY5HfPs07+QLgJMOuTkRtks1kAs9eoiPui6n58GFcKybHeaypuOZUKVqoyGzrJQ==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DN8tGpzd;
	dmarc=fail header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.11
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012011.outbound.protection.outlook.com [52.101.43.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 927961F00936
	for <linux-firmware@kernel.org>; Sun, 13 Dec 2026 17:12:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DN8tGpzd
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 927961F00936
Authentication-Results: smtp.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.kernel.org; spf=fail smtp.mailfrom=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SGDh6t/GQAm3vRG6tUy43Zj2z5k8r+heLUNSHoabXloaS7/+KAJhGbb/ZNQKtvADUHmiIzC8Nyku2Gcuw1Y3M4IYoYkEY3OSCkbaIJNOEXzyaCm+qCBEwhev3Q1+9KylsvlPPzzrDklYLJXEgJsZd7EEc2LzQXY7/Yu66zYS5OUk18mcFY3QIF3UOWL4x4qo1NwM+4hO0jsk72/tS5oQwWQCU3Pjbp+mZORh28beLl3L+9RXU36bEJL/ZDE15qqfUSRlPNbLnX75QMJ5lVAumTORaWqqOuF4UrkBuCn6os+cZIxBGV5Kvv1Y2E69ytgTL+hCuxyq/W+tvLhQwFcpog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4gKke9ZMXqYWbX03DL+1JRLz575DK211LFUodT56XVM=;
 b=twgjAKb/UPx22LlYq/Uy2I2kJAAPBo187JvwX1aY9BEe6LfIpjYU1IrY6yWF1AKPwvbP+GXCmL2F6AhqI5DAFoaFJWC4/M/Gn4jezUHV8i0+A3vrK9ICHgqimESG1oV4hbdAF6QcC/iKetf4C8B11FbHwrYW8ocFN6cc7PMCl+RxV0sXC56UIuyR7d1LZxxNODCXjFvXQxh8F0P3NVe60jF1ZDxnf5Q56hXAmPOSNIxQwDthAE0L6AaKpbaqqES64Ax2osWLit3Elz4NHox6qsh5R3GroMICb7/fdSarcUU6gc6J6+wvd4mGBADCduzGJWsEbrTkFBb/qVfbIuk7pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4gKke9ZMXqYWbX03DL+1JRLz575DK211LFUodT56XVM=;
 b=DN8tGpzdpt4ySjW3JwBF7MRi4avIVPmRO7i3+nzzyXI4I/v46P4zWzSOEx+NGq/qm+0hSo/dU88tw06aJWBbQCl4/axbKSk3rPXh2mpBKqiNOMHjfZfgU6BGijMoByIyPaRxaL9jQBUznK1S+3R/xzAz5KqADmyt5NVMckN2VGs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 CH1PPF93AB4E694.namprd12.prod.outlook.com (2603:10b6:61f:fc00::61b) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 13 Dec
 2026 17:12:09 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Sun, 13 Dec 2026
 17:12:09 +0000
Message-ID: <66b5d7d0-6788-4bc8-b274-4b396768496a@amd.com>
Date: Sun, 13 Dec 2026 11:12:06 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 RESEND] check_whence.py: add --list-licenses
Content-Language: en-US
To: Daniel Golle <daniel@makrotopia.org>, linux-firmware@kernel.org
References: <e90d4ad9dcdfa734cbc16c8a0535953604ae63ec.1796931687.git.daniel@makrotopia.org>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <e90d4ad9dcdfa734cbc16c8a0535953604ae63ec.1796931687.git.daniel@makrotopia.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LV3P221CA0029.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:408:2c2::9) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|CH1PPF93AB4E694:EE_
X-MS-Office365-Filtering-Correlation-Id: be5a9c1e-b797-46a8-a000-08df593c384d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	DDsPwRCWZ3a1wvNiB89LCcIICMRj4BRaSetY3HFDU/o2WvvsIUeuEycUi+8M/6qw9KwzeGmDBiLdo4hNvfX3arBdd4vNVKCgNSGOHIik0XyO+6ajJtRitYFJ+bgTNIiNxI6Ckbjin9Swr0FxACj2OlhBZFJmOsHt44gKYAzNDychhkXUdTq7P4CBBhpOre4KqsnEbxyMyyHNYnqU7kil1mr96/bU2Rf+29T3lqMG7pj1MYfwZA8zaaSrIbJoPifFiH1PhS9+tSJfApOxVQHJu3u1CuhLC0v0HJwBcFBsXLBaduJ3vLq9O0NiLNb21Odht5/AaiB6Uhc5IFpeVtHLxBGzFY5dPiTsMiIwxw+LcL4zx1APp6nKKdj9anoPvJHhvPtxmm6TAxkw8i1YN+KBwfmzQI8vgkPZSEshWF5fkH8BQich9i7UO3y2KhXgCBbntVZh8hdXMZb939cR0qmpv8xR/MBWYT5satKzkxC1pWKaqITkvPDu4vXx+nam91XnmtKTQe7iU0OVvS24eQWx5lCgZIp3MIu2DUfpBMNfy0VZS2ntHvq4KW2QZqZ+297SfffK1sXUEVl0qrCGCgDnRNWVUq7frQI/v5WPXfAJfLAXOlDuMYVD+hCO3QQv3LqH
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dUxVMGUxR1ptc05rWUozcFQ1bUI0aWZ5QldYVTg5MUJOMjByRGd1OUxkQVBE?=
 =?utf-8?B?UW50UW5wZHNseHRGcUpuUTZZcXFhQWhHamN2NEwyR0VQQ3JIaUFTOEc1YVZ3?=
 =?utf-8?B?N1plL1BwQmdTTkRuNUIvZFRIbTlWZHpYSEx6WE1zalBvbnZQWjFnRjJuNUdP?=
 =?utf-8?B?UEo2V2k5MUxxZW1DRzBQTWxmejEwRnFuVno5UVNEeGR1U1N1akxUMCtJVUh0?=
 =?utf-8?B?THozMXRJaXRiVVNraVNyRHdGbzE4c2VjVnhDYllIcVRObEFZZGRVcGRrK1Bm?=
 =?utf-8?B?ZXRHaHhXRkIwSFg3SE5zSk1CanRvRVdCaWdSQ01aWGtaOTcxcEhVUnYvbmo3?=
 =?utf-8?B?OGlOZDVCT1MxVkpnWFFJbjRraHhNVDN0bjBtaDFoSnZpUmZaaDlGeHloL2dw?=
 =?utf-8?B?SWwxOWlKaW9tL1NxVVpuSTExLzdTMjEzSFpKZ29QeUdJYkJlZWdiaDZMVnZQ?=
 =?utf-8?B?ejJzOHFTVWs4RWV2S0ExMHVib1N4ZFcxUWZ5Z0p4bE1ackZ3K2ZQNWlFaW15?=
 =?utf-8?B?NGJxdG1kbDgvMEJLT0lOMHhZenZjTllhd1FneGlPdlA0MmJTMGxhN0FwenZw?=
 =?utf-8?B?NzFKVy81aG9NYS9hdzFLTU03alV4aFRTOVZJRmJPTjQ2V2RLTU1ISVNBUC9E?=
 =?utf-8?B?b3pJeWVDVFhPallBQUNIbS9DQ0NCY3UyUURNM29hTUtQU2JLQ2l3NGdZdnNr?=
 =?utf-8?B?enYvUFBRVjU5ZHNjNi9SU2M0S2lBdExUTUk3Zzc3bTVidlVlcVZ1b2IyVTJP?=
 =?utf-8?B?NHhnc21XcTYvOERZcDF2R3cvZUNCQWRMYjUyZDZaZUhBbkhGRWYvc1ZiRy9J?=
 =?utf-8?B?NThDTEZhS3k0QXR1RFZRVEN2am5FOE1xdWxlZmNZSkpxQTdqNW9sNTMzN2p0?=
 =?utf-8?B?YTRmY0dBUFZPL3BYSldOOG5scEJoQmlRSkphNkkxbEQrK2hVY3B4Uk5lMkk2?=
 =?utf-8?B?eFhJc3Q0dWNMQmd4ZDBXT1hjZ0kvWDNEeWpIK21Ib3FCS25CZWJrZ0JGRVRP?=
 =?utf-8?B?VGdPMFNKSWtteHA1aGhzNElUNGZRemVmZlNUV1EycGh0UHFwRjA5TEF6VTFS?=
 =?utf-8?B?QTJrWHpUN0RNRkJBWFdZQzBvRDVpZzNSd0pDL1NuTFArQkFab3Vhc1RTQlJB?=
 =?utf-8?B?N2UrNWgyZXlTblc3WkprSjYxL3hRbDNLNEVJNDU4TUwyZS9nekhrU28yYjZJ?=
 =?utf-8?B?eUJNVFlnMzBmRTkwZElmRTdrbEFYSEJXMUxsOW1OSFNmUnRjYjZXZEFCN3lU?=
 =?utf-8?B?eGVDTXJET2pEQ1FIMjRxZTNKbm1yRmV5VVMzaEdST0NNTWJZZUwyak5sd0hP?=
 =?utf-8?B?aFpBR0ZLdXJDQVZpZWNWWUM4akxvNkdUZDV1dEc3cWZEVjZ6KzUzM2RpRkZF?=
 =?utf-8?B?UUV5aEthUVYwS2FrTjNLVHZhWG9TbVp5a25kZSs0QmkzMHYydXY5aC85L25Y?=
 =?utf-8?B?bCsxWjFwQXVDWDNmalducmJTZnVyMnl1UXI2SEtZSGNjV0hFVENrdUY2a1A5?=
 =?utf-8?B?OGVINDREaXdNVGxXb1ZRUTkwUFM1S3Z3d2lEcjNjWUFGMHRGN3A2aTdmalpQ?=
 =?utf-8?B?SlQ1S3JzekxsczFTSklOK3BTSXVsKzI1aklPRTdyb3hiaGpBeVlDeFNUczgz?=
 =?utf-8?B?emtXeWRQR3VCbkV6TCtjWFk1dkZ3aDBNak5wcUkxSG5RWEpQWTduR0JQbDhs?=
 =?utf-8?B?SmYxRFRWUCt4elZpNTVZQlVaOHQxWWJtL0d5dm5tVWdQV2RGV25nQUxoaXA5?=
 =?utf-8?B?ZkdLWm5xcU5IRkNROHhmaU9HeHltbC90SnNGL09BYkQ5MlZpbDJWeTBrdU5H?=
 =?utf-8?B?RURBTnFZNzZoUUhMdkxBY0MyL3JOMDV6eXR4WWRkZ1R2aklyOXZnM0ZXZksx?=
 =?utf-8?B?bVpWUHQ5ZzhlcjlPVmJDNDJONmY2enY3RmFQbWk1ckFtQVY2ZWVhTS9GY1Vq?=
 =?utf-8?B?MGxLd2xwa09HSjk1MEVWTVM2Qzhyc3hReUVHc2hiVklNUU1aU3NpbldIbGQv?=
 =?utf-8?B?ZnF3aUJudG9jTFZnbWNQRFVYYmlkZjRnMlFwLzVtTVh1WFNJZERDQUkyUmV2?=
 =?utf-8?B?ZmFhOUhnSWw4RG4yL2dvK1JBSzhRYlVHREhPcXdTdkNSazBELzNPaXJaSmVZ?=
 =?utf-8?B?K3NsOG53eTZxWnhzNVZnLzRRS2RnQ0RIRHlpZm93NFNJTmFYVW5uMlZkN2Y3?=
 =?utf-8?B?ZVc2NDg0OWhJSXRzN3pOci9sMEpBSlNTUWJ2NXNlNmlDQVloSTdyVGZtTjUy?=
 =?utf-8?B?aUlSNHgxalA2Y1hoUHg3NkJUU1h6TUVXS1lsTC85YnJiTmlmUlZrY0hFSTJW?=
 =?utf-8?Q?FLeU35Oln0rbicwmOk?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be5a9c1e-b797-46a8-a000-08df593c384d
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 17:12:09.0024
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qwItwOz0vsNa26jtwJb0aapKMl6caLlxZkW0ldZqspk19T4ApxgZePmfA4lukLlrtEf1cOOXyUNcPoKXqEqSxw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF93AB4E694
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FORGED_SPF_HELO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MENTIONS_GIT_HOSTING,SPF_FAIL,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/13/26 04:53, Daniel Golle wrote:
> A packager that splits linux-firmware into several packages needs the
> licence of each file to label its packages, and has to re-implement the
> section rules of WHENCE to get it. Print it from the script that already
> parses WHENCE: with --list-licenses, check_whence.py prints one
> tab-separated line per File and RawFile entry with the path, the
> SPDX-License-Identifier of its section and the LICENSES/ files its
> Licence line names. A field is empty where WHENCE does not give it.
> 
> The lookup of licence files and the unquoting of names move into helpers
> shared with the existing checks, whose results are unchanged.
> 
> Assisted-by: LLM
> Cc: Mario Limonciello <mario.limonciello@amd.com>
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>
> ---
> v2 RESEND: resend of patch 3/3 of v2, unchanged, on its own:
>      https://lore.kernel.org/linux-firmware/4ce52bf7792e559a60cce8b3ff15f0a4898af3cd.1796930126.git.daniel@makrotopia.org/
>      It needs commit cdf50e59a9ee ("check_whence.py: check the LicenseRef
>      identifiers"), which is in main now; the linux-firmware robot imports
>      each mail on its own, so it could not apply as part of the series.
> v2: no change
> 
>   AGENTS.md       |  3 ++
>   check_whence.py | 99 +++++++++++++++++++++++++++++++++++++++----------
>   2 files changed, 82 insertions(+), 20 deletions(-)
> 
> diff --git a/AGENTS.md b/AGENTS.md
> index ca312e5b..ae883f26 100644
> --- a/AGENTS.md
> +++ b/AGENTS.md
> @@ -155,6 +155,9 @@ check and it reports a phantom mismatch.
>     (`make dedup`).
>   - `build_packages.py` — builds `.deb`/`.rpm` (`make deb` / `make rpm`); templates
>     in `contrib/templates/`.
> +- `check_whence.py --list-licenses` — prints the SPDX identifier and the
> +  `LICENSES/` files `WHENCE` gives for every `File:` and `RawFile:` entry, one
> +  tab-separated line per file, for packagers that split the tree.
>   - `make dist` — builds a release tarball.
>   - `contrib/process_linux_firmware.py` — maintainer-side processing helper.
>   
> diff --git a/check_whence.py b/check_whence.py
> index ce8c6e84..cf6096f8 100755
> --- a/check_whence.py
> +++ b/check_whence.py
> @@ -1,9 +1,26 @@
>   #!/usr/bin/env python3
>   
> -import os, re, stat, sys
> +import argparse, os, re, stat, sys
>   from io import open
>   
>   
> +def unquote(name):
> +    return name.replace(r"\ ", " ").replace('"', "")
> +
> +
> +def list_licence_files(line):
> +    match = re.match(r"Licen[cs]e: (?:.*\bSee (.*) for details\.?|(\S*))\n", line)
> +    if not match:
> +        return
> +    if match.group(1):
> +        for name in re.split(r", | and ", match.group(1)):
> +            yield "LICENSES/" + name
> +    elif match.group(2):
> +        # Just one word - may or may not be a filename
> +        if not re.search(r"unknown|distributable", match.group(2), re.IGNORECASE):
> +            yield "LICENSES/" + match.group(2)
> +
> +
>   def list_whence():
>       with open("WHENCE", encoding="utf-8") as whence:
>           for line in whence:
> @@ -15,21 +32,8 @@ def list_whence():
>               if match:
>                   yield match.group(1)
>                   continue
> -            match = re.match(
> -                r"Licen[cs]e: (?:.*\bSee (.*) for details\.?|(\S*))\n", line
> -            )
> -            if match:
> -                if match.group(1):
> -                    for name in re.split(r", | and ", match.group(1)):
> -                        yield "LICENSES/" + name
> -                    continue
> -                if match.group(2):
> -                    # Just one word - may or may not be a filename
> -                    if not re.search(
> -                        r"unknown|distributable", match.group(2), re.IGNORECASE
> -                    ):
> -                        yield "LICENSES/" + match.group(2)
> -                        continue
> +            for name in list_licence_files(line):
> +                yield name
>   
>   
>   def list_whence_files():
> @@ -37,7 +41,7 @@ def list_whence_files():
>           for line in whence:
>               match = re.match(r"(?:RawFile|File):\s*(.*)", line)
>               if match:
> -                yield match.group(1).replace(r"\ ", " ").replace('"', "")
> +                yield unquote(match.group(1))
>                   continue
>   
>   
> @@ -50,6 +54,45 @@ def list_whence_license_refs():
>                       yield name
>   
>   
> +def list_whence_licenses():
> +    """Yield (file, SPDX identifier, licence files) for every File and RawFile.
> +
> +    A file takes the licence of the Licence line that closes its section and
> +    the SPDX-License-Identifier line following that line. Either is empty
> +    where WHENCE does not give it.
> +    """
> +    sections = []
> +    files = []
> +    closed = None
> +
> +    with open("WHENCE", encoding="utf-8") as whence:
> +        for line in whence:
> +            match = re.match(r"(?:RawFile|File):\s*(.*)", line)
> +            if match:
> +                files.append(unquote(match.group(1).strip()))
> +                closed = None
> +            elif re.match(r"Licen[cs]e:", line):
> +                closed = [files, "", list(list_licence_files(line))]
> +                sections.append(closed)
> +                files = []
> +            elif line.startswith("-----"):
> +                sections.append([files, "", []])
> +                files = []
> +                closed = None
> +            elif line.startswith("Driver:"):
> +                closed = None
> +            elif closed:
> +                match = re.match(r"SPDX-License-Identifier:\s*(.*)", line)
> +                if match:
> +                    closed[1] = match.group(1).strip()
> +                    closed = None
> +
> +    sections.append([files, "", []])
> +    for files, spdx, licences in sections:
> +        for name in files:
> +            yield (name, spdx, licences)
> +
> +
>   def list_links_list():
>       with open("WHENCE", encoding="utf-8") as whence:
>           for line in whence:
> @@ -57,8 +100,8 @@ def list_links_list():
>               if match:
>                   linkname, target = match.group(1).split("->")
>   
> -                linkname = linkname.strip().replace(r"\ ", " ").replace('"', "")
> -                target = target.strip().replace(r"\ ", " ").replace('"', "")
> +                linkname = unquote(linkname.strip())
> +                target = unquote(target.strip())
>   
>                   # Link target is relative to the link
>                   target = os.path.join(os.path.dirname(linkname), target)
> @@ -230,5 +273,21 @@ def main():
>       return ret
>   
>   
> +def list_licenses():
> +    for name, spdx, licences in list_whence_licenses():
> +        sys.stdout.write("%s\t%s\t%s\n" % (name, spdx, " ".join(licences)))
> +
> +    return 0
> +
> +
>   if __name__ == "__main__":
> -    sys.exit(main())
> +    parser = argparse.ArgumentParser(description="Check WHENCE against the tree")
> +    parser.add_argument(
> +        "--list-licenses",
> +        action="store_true",
> +        help="print file, SPDX identifier and licence files of every "
> +        "File and RawFile entry, tab separated, instead of checking",
> +    )
> +    parser.add_argument("files", nargs="*", help=argparse.SUPPRESS)
> +    args = parser.parse_args()
> +    sys.exit(list_licenses() if args.list_licenses else main())
> 
> base-commit: 17f11231e81a439d5f29a3fd8fa74992736dd07c

Merged in 
https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1453

