Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939CA606A32F
	for <linux-firmware@archiver.kernel.org>; Sat, 19 Dec 2026 11:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cn3kzeL3
Received: by smtp.kernel.org (Postfix)
	id 883C61F000DA; Sat, 19 Dec 2026 11:20:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1797679256;
	b=dZ4HvfuW42mFVbtEx+IIgCn0zGAf0lWvnkLiIwLSc2mlmxjrnm6VR6AyeAYRD/FtkSgv
	 Gc+vaQKbOqqW0Kdvcd/uXrJZzlnxYoe3dRki4WzMEz2cS5cpK91wk06BprRN0oaUS7Gqx
	 KoiU3gcWy2rRmtBwdgf3DgWpBAU6vsaQcF8WvH7qA5zC7PIrtEKU195jYGOgfp10sLBi5
	 24+79Nc73ADWk4w8lifftAP48GJti4OX0ag8nkJVPMfnY3Une01TaKsxy/UFbrnIZthTb
	 8vs8cErbrd48eI11nCIfLRhxT6vPDKUN+BG8TW/aCgU7iNy6ddgwPDqiKu4qxr7rXXg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797679256;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:
	 Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=A/pHw9nA5br0yPQs+q1sxjwBEic2Koqfs6r+WopdNfc=;
	b=FnL39Om4Ojiv4YiqCPILSyxO0B6Ia0zYjx7GxGAdKsskS3G9qI2Xgi1Z0CdRcRb4qBxI
	 x/3oQES7U2X0rWY6gJptrEK2XcHbvpq4J3j25/2ZRQWe/8FDazHKcgW33pVo475hAstIx
	 INcfNI6ndloyMS1AHBhiEiNt1cqAYIUj5HQokfbCA1M+8CsuWOA1Qu019dtQwhoi7WBaf
	 1NiqLLpUWGYpF9NdqUBI5L3HEPGb5pq8S1cDpc75AH4YwEKtIlK3ceGikUjBwqcXo99yy
	 UWozOtRpF1/0w55JRcfeA0lRHj9mAVBHal6/etSOyx1B1u7k42HCO3PFXHQkCfZDFTg==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cn3kzeL3;
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC6191F000D9
	for <linux-firmware@kernel.org>; Sat, 19 Dec 2026 11:20:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cn3kzeL3
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org CC6191F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797679256; x=1829215256;
  h=message-id:date:to:from:subject:
   content-transfer-encoding:mime-version;
  bh=A/pHw9nA5br0yPQs+q1sxjwBEic2Koqfs6r+WopdNfc=;
  b=Cn3kzeL3hCECr9gIrir3rikO/iIH0drcdBBBTaIIwc3rxI4tDj9ehIQq
   kfm3+jiTkQ5ROsR2+bvWBIgojfD+W7mOcbPaCpLHAT5FBYuJD5zvFtJsQ
   QHYynaQGG627mYTQ2F7tWropcSicvSZ/B3JyzRLgzZXSsJtw5zV+PZHNF
   RiL/wmiC+456NTKeIMZrpsnW3yUxQgv3rVI56qiEJQOllpABcTPeme9kZ
   tl2squ2FSXbi4dx+kIZUP0Lr/JTqJvrc3xDAvU6Ng87I71zCksfa/mJ1+
   Re/XdTtw/FO762ssuSNWeRu5nl01dnCHWzy3fpoHbFIRRhzu9mTkX3IXf
   Q==;
X-CSE-ConnectionGUID: D/0uMTUaQ3maWwn42sUXzQ==
X-CSE-MsgGUID: /Ev5Wt6nQ06+cN8e6DXHCw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6808965"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6808965"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 03:20:55 -0800
X-CSE-ConnectionGUID: gckJFsI/QESAKq+GVjyRmg==
X-CSE-MsgGUID: SatugPlgTxSkYcbbVpMciQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18149942"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 03:20:55 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 03:20:54 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sat, 19 Dec 2026 03:20:54 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.63) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 03:20:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PjU7r4CON+Yl9qX99AjCs+bqLFXtPCfMmZce5htvhNwhG5nobuDjEYWEgKUang+PrIVNQeXWxMvnTsZtBeymi+ci0CbCU9UJMfZFwsSiIclsEL46vR2x17UdM/zOS5RnFZN+ALgIOM/lmZ3Jn5o8oUkYoOsQYhd3GcQGXwaUQ25IJACN9QXQvL1ZE8SOfczwdkQdWSBSZNcYg4CAOtvtGKExflISxrjKOKp4h+u11iicZkWQZuAQnMPVA3XplkNo/xYSzFXIqEiNZJpspaWGuDOs7vXJ8GDKzl4mzzANSgrAa/M95uGcbgHY0XtfJQxGFla63ZA9DkdOVAwlAEpPLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A/pHw9nA5br0yPQs+q1sxjwBEic2Koqfs6r+WopdNfc=;
 b=ciSF8Me+2VgBvVj7yu+9mXcldsijMJpHEZaNF5vuIDHmAxDwqby5VcNTSIv03s3ygTSqW7s3C6r1lDKyWuesQfnNLYno2uBzJrczMebhHvf4vEVcv3T445U2gRKmwTzDW5g5FggChotHVYSa/ziSvw7dReIriitav0A6CrXTc+DnQsTXgC+6ESDi/Eh6kjAboYy4qLfHwPAKyz/+7dQNc8bj/Sw0B3Z/5nNayaCGNV8++E4M9DSiDgHPvvze4saaj6tV5Wr9/11gUv88sEySyeyIaa+CNrzltGXy+SXnVJ02boo02gpWkvS6wtYNaGIqHxWsv+O08RUTCxI1Q6vkjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4952.namprd11.prod.outlook.com (2603:10b6:510:40::15)
 by CY5PR11MB6212.namprd11.prod.outlook.com (2603:10b6:930:24::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sat, 19 Dec
 2026 11:20:51 +0000
Received: from PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086]) by PH0PR11MB4952.namprd11.prod.outlook.com
 ([fe80::28e0:902b:4ee:4086%5]) with mapi id 15.21.0731.009; Sat, 19 Dec 2026
 11:20:50 +0000
Message-ID: <d4b4b4eb-b4e7-4057-a15d-8f23b2bc3a63@intel.com>
Date: Sat, 19 Dec 2026 12:20:46 +0100
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: <linux-firmware@kernel.org>
From: Cezary Rojewski <cezary.rojewski@intel.com>
Subject: [PULL] intel: avs: Add AudioDSP base firmware for MBL/RPL platform
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: WA2PEPF000008C0.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::69a) To PH0PR11MB4952.namprd11.prod.outlook.com
 (2603:10b6:510:40::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB4952:EE_|CY5PR11MB6212:EE_
X-MS-Office365-Filtering-Correlation-Id: c4552423-7bad-404b-5099-08df5dc2234b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|261026140227099003|10067099003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: qCetC1RqYM66WpMpuOu2RYd5fUSwYo3BCCP86CtGMAKBO1eJTMmq6Zm190B3ggNQyalzfvFFLl8cgC4rss+EOEirlx20ZyrHsDV86fK1cTiha8IrrYSFZNAaDQXIL/wWKx2ncB7rhpvp+Od6oXhFrvbrb8C+Zfgp0iDsLJQtugGXgr6KX8BQcSyidEX37ZnWAdb358LaBN5hotaeRqgsMsvemuzNmNb1skBBzOpLKpjazvk1nBhke31u7QZnGkh+HOelmTBdfKQ0d1A2EJW7WZ4N216anQJPXlUrn5MBOSnPk4hhdjF3qLRwMTnncQk/CZIeU5PH4szoPCPZJEXBbU0308gZEpFDjWvQftuHfRql++X7frpYuKrM7V4zkFSi0/CIovcCjxp5ceIGBLlr5JtXi5imP0jHNbcJdQS/YniJYMby1eJ2onn4UfqnEGIpQGh1WgTVxG859Cws161AKl1V+GPS3C/OaeTUGad3FAPZ9nBv0MLHeKjtt2gOuFq+v5P57x4XZ3ns/cFUCfqJELNclU2U4ahs3+U6aEpXQGzC+r0/onMTb0y4oaORizVUG0+EazSjV5LnH0NvZy5wpyC1aZ91GL+/Uejhagp+7TKvs2TRVpiJ8+PQSxG4HLi/Lr+kRykxtw5wZk8r/+FSIAVGyU9GB1SyiGCuiM5QwM8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB4952.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(261026140227099003)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Vm1xVy9xRWgrb2d1NHBrMUdFNStEWUNVSjdHeHAyU01Gd3oweFdIVEVJRWRN?=
 =?utf-8?B?cTF2WVNQSU0xRFZvN3V5a0h3R1JqWURwTHc0K0NtWHZVNDJVWHVLQlZvZSs5?=
 =?utf-8?B?UDljSEpnM0Uxc0RCaVBqWktydWFyUlpxdFhrS3NXWFFIOEN0a2hpS2huNG0v?=
 =?utf-8?B?OU1zcllBNTRiV2tuR2ZiUDB1RmFVeVZuNHUyTlRtQkVzTDRGNUNlNEluazBZ?=
 =?utf-8?B?NEZJK05KVDFhNzhDbEJ6MXd0ak5vRlFJQ3Nua1VXOUpnbUFCMXF3N3l3WTF5?=
 =?utf-8?B?U3NVQXpPcU9iVUQrU1hrUXF5dUJEZXA3RTErVS9NMXpROVkvOTY5N2wvRy8y?=
 =?utf-8?B?dDZ4RUFXaDBOV0JlTW9KUTZJL3FjdGxEMjB1MjYwcVlMUlV4NWdwNFJPaCto?=
 =?utf-8?B?d3hyWWY5WWR5NUt1WXNwVE5uRVJ3VFRwNVM4YTVrS2dCWUQxd1FoNHlwS0tn?=
 =?utf-8?B?T0RDc1RZUm96ZERjWERneFdTSFV6U1RxZFhnazgvTWdRb2FFMHFGUlI4c0Fq?=
 =?utf-8?B?d3Z2dkJ0cW8rS3FpRHg1Vmx3SVRkQ1RSQ0U1TWJ4TzZoMzlZVERhYWFNMG9m?=
 =?utf-8?B?UFB0VC8xUHBUM0VqN3U2KzBSdHdRakFXei83MmJqNS9HTENpSzBnb3lYWDBR?=
 =?utf-8?B?QTVhQU1uN2o0czY5TFFUajZXeEZsbFl1WDZENFpOcVgvV3F6bCtRcTBORzd4?=
 =?utf-8?B?YSsyQy9sbURRVVBQWTk0WlV5ZHJyMC84WkdyNHhFMEF2c0FoSXUwYWFiNlY5?=
 =?utf-8?B?TDZaMnhKNGxOMTFiMjVGSkwvZkdyemdPdFR6dEx6UEhYcnE2VXVDc3VmaVZT?=
 =?utf-8?B?U2o5eW9qNjF3TDJ6czRvVHZwclRYL0ZrUG4vaFFLV0Q2UTJ0b1ZvVERySE1J?=
 =?utf-8?B?TndZQk9UQ1drM2ZsakVrcGI0aElZZWFNdFNWUUJsUXdwOXJ3RG9qMkZnRDkv?=
 =?utf-8?B?aWJZTUtCQjNaNFdHNzM4dk9uV0FtQWZJN1M3Sm9BN2s3UGM1dWlsRXhYbDBD?=
 =?utf-8?B?T0d2RjB2aFd1WUlJdGMvd3pUckZ6WnVDMzNBaVpHL3dSOUxCUzJCTFRPRFNW?=
 =?utf-8?B?bXdBTjVvUDNhalVLNEJTcjl3VGlzell4SHlvQ2hpY0VUU3hyWlZFRTFWdUM3?=
 =?utf-8?B?cUJaRWUyc3V4ZVp0aVFQVDVHT3YrZ3IxVmNUMnpIbmp3SXFOQnIwUmJtQnEv?=
 =?utf-8?B?d010M2NFYU5KSGdxZGxLZHIwdGp3dndWOGM0Y3N2c3lEOFM2M08vRzVnS2Zv?=
 =?utf-8?B?OTJtUHVhdElEcENQSWx4KzhiaGpkOFYvTnRJcDBNY2RNN1hyRE5EMmxZN3hP?=
 =?utf-8?B?Z0dReG9LbVY5UWFJU0EzU1pSNER0UU82UElVMjRQc1VaOU1CejhQbll6MW1T?=
 =?utf-8?B?U3p4WkVMaSt1NVdMTXVlaDB1NDd1a1krR3pkcTMvTUNETi93cVM1dVpXbUk0?=
 =?utf-8?B?eXd6UUdzMXordHZDeHJuTmx5UUp2aDVybnJPejB3V2ozb2NzbSsyYnVTbGVk?=
 =?utf-8?B?SXpSbmo5SU1NaWlPZnc2elp0T3k3SDc0NFVRbzR6MnhtaUhlU0lyRFl5V0tQ?=
 =?utf-8?B?QnFSbTFkRHJLVFNsMnhGVk1PUlVSdDdJUzRhTXZyK1Y4UzdxUjd5UWRIT0hY?=
 =?utf-8?B?Y0ZZQnJvaUdMbXlCYUxlSThSSzRnVWZFWk0xODlIcXBRemRYdG8rcXlDdWtp?=
 =?utf-8?B?U3BKM1kyNHdCOXQxUEp3eEcvNGxKL2U2cGkyQXFBQ3BROW5vRnBtSzN3Zk1v?=
 =?utf-8?B?cXNEelNNTHhTTkkxR0xmMkNtQmtKV3hkTitnbDR4N2hUSmYvWGlOKzdwdU1o?=
 =?utf-8?B?RGk4VmhQSi9Wb1pjLzZhM1ExMTVTKzc1djc4NVlsY2RFQWZaM3FneFVzZkVZ?=
 =?utf-8?B?dFVUT0NOVkhSMVlxMUZvVmxWTllPTFpFMlQrVVM1eEhVSXR1N0JGamRoaEY4?=
 =?utf-8?B?WXFGSXZpZUpOVEN2eW05anNrci9GVDNiekpTTXVXNmVvWmF5aUtVOHpOeU5O?=
 =?utf-8?B?NU5WRHlnUlU0TUlZSXFOVFhMREZNSEcyRHZjS0cycnJsbHB3QUU4THpmMXVX?=
 =?utf-8?B?bWZHQjAxUFlleWR2VXJESzl1RGlrTlh3QmtGK25ibkY1N1FwZVl1MzF1aWhG?=
 =?utf-8?B?RWphSVFiTGtxa3QrekR1N2R1clQxODUrQzUycTJMOVRIQ2grUDIzaGNzMWJ6?=
 =?utf-8?B?S0YwaGVHVm5QcnY2Rlp1b0g0Zkx4S055SUJlUk1wS2ZndTl4UzRqUUNqZUo0?=
 =?utf-8?B?L251S201Ymo2djgwT0NJMUhxR3hmK1Q4cGZBcTRVWlc1SEZ2UnNnakhnQnJm?=
 =?utf-8?B?WXVhRWxzdVdaSmFBVEp2QXBlMkJEZVRHbGt0VGFjdUN4d0t3cElUUT09?=
X-Exchange-RoutingPolicyChecked: ZQd4/ZZfBZi6QzwYv81Bhd4GqXjBejlWSLZnWxTe/PMhNQBRpsXAhQX4bA1Nfb8ObcJT/u/xkyrOwnxIFSEtNPeMd3oalbNqLSxaj8DHOtjqCWR2H79H9dgELIuRtY+azayt4VrLLsIOUzG724W8QjB+OeNnfgb/FBZhAP0bZnZtec3BG+sF/BuTpEFcPh/vesfH+lZIe2ZzkGa2o6Mp5SbqaEJyyX/SDRbdfAnGnq8hQPTJ5AaWgQ7gKCcfzB+KdZAzUt5mNVZcTkI7Ib9aN2r5NVoiKiQh7GInOnHN14n358QrFgvTIVW0OqfudhPqZbdDPiCMVaCQAyBkzBUDJQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c4552423-7bad-404b-5099-08df5dc2234b
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4952.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 11:20:50.8277
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sMMjY1ep0mr/c3v0AabZ/cw16ZzjTOIp1Z6z40G+Xn1J5cwjP8Ou3ZXLTByXLRIJn8+z/Oc8Wu1xu8IKZDxawSqk/9lE4QamLMDvki8GEss=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6212
X-OriginatorOrg: intel.com
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Provide the base firmware binaries for AudioDSP for Intel's MalibouLake
and RaptorLake -based devices used in the Automotive area.

---
The following changes since commit 8ac1360fee2a2144c9ece5a629fc868562ac5985:

  Merge branch 'maili-lic' into 'main' (2026-12-18 10:30:30 +0000)

are available in the Git repository at:

  git@github.com:crojewsk-intel/linux-firmware.git for-upstream

for you to fetch changes up to 290b7bf596e8aabad51d244b90acf822fa14fec1:

  intel: avs: Add AudioDSP base firmware for MBL/RPL platforms
(2026-12-19 12:15:27 +0100)

----------------------------------------------------------------
Cezary Rojewski (1):
      intel: avs: Add AudioDSP base firmware for MBL/RPL platforms

 WHENCE                         |   4 ++++
 intel/avs/adl/dsp_basefw.bin   | Bin 0 -> 690308 bytes
 intel/avs/adl_n/dsp_basefw.bin | Bin 0 -> 690308 bytes
 3 files changed, 4 insertions(+)
 create mode 100644 intel/avs/adl/dsp_basefw.bin
 create mode 100644 intel/avs/adl_n/dsp_basefw.bin
