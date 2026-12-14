Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3227606A331
	for <linux-firmware@archiver.kernel.org>; Mon, 14 Dec 2026 11:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cT3LYzNp
Received: by smtp.kernel.org (Postfix)
	id EE52A1F01569; Mon, 14 Dec 2026 11:54:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1797249279;
	b=1IwwP+Trp7WSn6W0pvbp9zWKGAgQqpqSdJP0Hb6m7CyO8uqu1zqmtIQGkVPDki1Pe823
	 F+Fike3zEMSaqfeXe9ZswPpBPaeD1KYfF895gCK3noEqoNZ4SHT4DYUEYTMkvwznZpXWa
	 nkNnYO/hPBNxhC8JcId0W0vqlzyj2e982K7qovwPA/S2FW+gtOIfCnTy9diR1YY2+hu+O
	 mvgQw+2290Z9+iPPzDbg5LzLQJbfrry1Y+E4sBqBTAc+l6GRYUcExQe22CAXohzgDLhLs
	 MGQdxmarqLoRiGNlyHFYlx3JDXvsart7qj57o02bcK4r4TGL6X8MT7x8vzdubSoqiwg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797249279;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=L79akXMiNYn/AS0I9inMqCnQjG/ps8Y2whQGDCrt8r4=;
	b=IstyB73RGaoJ8Tl1sWEa8S0NUEfM+6J2dkSnvw1SDmq1ltj4AWfQZls3V1/vzSB+Jcj3
	 Jd5KYa4cbeo+X3/rlGoxCyoeqDc0dktAqsI05RP2WqHhH3AvkBm65ZGu8AEz1TwlbRKE+
	 m+X/kf9aEKAPrgFt1jmUwmmUtJwAAecBAmI3INc7aYR7EKvBKDz31GOrmQ6zPHew0i9En
	 rScwThghhYO48T9N+0aniplSEH7UrFzx2R554e5KhUw9LyAav1OzwvIgCDHeNthxOtNnj
	 oTHFFW0iCHnxmV8vs2gi3tjpFAPjjScY4vAAPHDd0+hbEBmKDi5R1u6kKLw7m01aFpA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cT3LYzNp;
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9925C1F01565;
	Mon, 14 Dec 2026 11:54:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cT3LYzNp
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 9925C1F01565
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797249279; x=1828785279;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=L79akXMiNYn/AS0I9inMqCnQjG/ps8Y2whQGDCrt8r4=;
  b=cT3LYzNp9WO6xP1mDsLvNtMFgpjI0I2AWkPZ2CX99fdoor4p4pa8sFQB
   O5yJt//PlXzn5j1AHJL/8TUXLWxTJiV1wn2yhrwZEv4dU0lRi7rkRKvjH
   rxLISEtNxJgERIO2Kfko8tBYhtMfXYw+50BfwB3ES++3yr0yDyHNix2mw
   DQ9gh4uzDcu2E28B97P6YgVpIQrGMCkrTEw4UCotUeZ+r6lyVoHtFo/xU
   ZRdzG3KQ6nqbRHjFi9jyY+XcY1mIc2x6TLWVtEzP3OLkAOcLWlfIJ3OhG
   RF/I4zKXD8zlH3Tce0sQ936+tFfrqmvWfVX4ghJEhbWL98o2eCsvU6YHn
   w==;
X-CSE-ConnectionGUID: Dd34shZGRd2B4soD2tR1vw==
X-CSE-MsgGUID: 3T9pidkdQxCZ/98++15g3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6384668"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6384668"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:54:38 -0800
X-CSE-ConnectionGUID: NvSo3VScS9mdFVY1g/PHBA==
X-CSE-MsgGUID: Wdq3YuspSmOTIOCzpKaFDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16634787"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:54:39 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:54:38 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 03:54:37 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.5) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:54:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kupGsa78aVU16qqm6PHy5r05DjH/FDifqbsY/FCjKovU8WWMb11wvzpejPLKWcdC5LeiAfYS8soc2l2wOcfZxytn5LGl/lvCV5nGaytcdi0PuILxTcmOLI6o7QWcPJm8HqFFpsPp4wXl66p7+YEdOCiIONpEbljWVE+c+6mmZ1ktD/VgS5fxQGcPH0lEE4DXj9KN37EK+fg61GTD6rte3epsYdlxvRxSuU82FJ/hc9EfgCJjqWPqNj8tEtNWGjJzGoRhqQuWHX1Lo8n/Uz4kbBrui+elQHQxFWJqiMRTsEaKeie+/9ew4PxgyQkWV8VHl5Fmnfz1bfVWwhZiGzcBxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L79akXMiNYn/AS0I9inMqCnQjG/ps8Y2whQGDCrt8r4=;
 b=snsdsN+pRLoRvVAj3bSqlicU9tASi7ywQGmbannx3tYp+NPa9Kq5Wq2R64UwDDY73H3ynMPL7+UzYPVB5pLXg9d5c2vgOlpr2vg0uGotKrRVGntJdBahpv2oZelFhZY1dStLVPWTw6hW6ZBnf8P6M6Q5wM9s/anTtaoqnIzQ9oqP4PM711A2+Qwn1p1Qi2Y90Vt1gYJXcilBLpMlw3bjUSHQi9VilSk2EOWWrppHyltLHfaOcPMCZYLWrryDsixGeSirb9Z1+E8cKV8fsyiHeqc4TS2LSx6HMh60qqX0oE7G5sVKlRgC6sbNCykyGyIlhZw6BTPP4Ivybjt4EnzapA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 (2603:10b6:208:626::22) by DS0PR11MB7785.namprd11.prod.outlook.com
 (2603:10b6:8:f1::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 11:54:29 +0000
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805]) by IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 11:54:28 +0000
From: "Korenblit, Miriam Rachel" <miriam.rachel.korenblit@intel.com>
To: Josh Boyer <jwboyer@kernel.org>, "linux-firmware@kernel.org"
	<linux-firmware@kernel.org>
CC: "linux-firmware@kernel.org" <linux-firmware@kernel.org>, "Grumbach,
 Emmanuel" <emmanuel.grumbach@intel.com>, "Dreyfuss, Haim"
	<haim.dreyfuss@intel.com>, "Damary, Guy" <guy.damary@intel.com>,
	"kyle@infradead.org" <kyle@infradead.org>, "Hutchings, Ben"
	<ben@decadent.org.uk>
Subject: iwlwifi firmware update 2026-12-14
Thread-Topic: iwlwifi firmware update 2026-12-14
Thread-Index: Ad2Lwa8j4VQMd+iqQRGCudbCWrz0Wg==
Date: Mon, 14 Dec 2026 11:54:28 +0000
Message-ID: <IA3PR11MB7213134A41471C5F678EEAB74BA3502@IA3PR11MB721313.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB721313:EE_|DS0PR11MB7785:EE_
x-ms-office365-filtering-correlation-id: c582082f-c65e-408b-7e21-08df59d90218
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|38070700021|10067099003|261021121427099003|261021123027099003|261022105027099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|56012099006|11063799006;
x-microsoft-antispam-message-info: hcbk7mDcGiYphZGqjNqDklg0aoak/CcUXS/y5Hj/7d0a0vSqdAugeJNkjlKtomj/VHiRupPsixF8R4/pd/CnJMQyeZZwQQrp3PruW0JIttDr+xdQ5GC7hauV0bUJkGRnuiywJMItYIpk7mWNswFaRgffsr81zjNAVrYSQS7eGnIhFFvtVpuCXFyjZ48IUf4hbPatd3mRmU1S5pNF/Iy6mvEBbC5SixYyJWUNmkzvSfrmzwmjKRJec54hd7kWVsguhQtSOferIbfRyCWRfe+9beyBhxxeXF0EQPd+6OxJz5HPz6AG22q2oqWPSDrmfS0gss7IHo3nNCYQKHcN5m4Ob4sStpXj5nqHdG4/5JKYWMduTTrey6v7PyWgNeZqW65GZzh1Yz563HihJf5m+KX7yHlXpDrICxUCiOGS21W+vEjhUq5mRXFTdmNJJtuhrt/frvpjlo9YRjMWETqDfefWHEObiLdzmMVvQQRZBGmnfos/qIVjHqq3yAJUyqv4Py/NYByLjuB8O8zSsBkTookZlZNeFGijF7oHaO27kuM06jS7Z9yJv5t2AliDOONHC/PrTnOm+yrfKiJ/SH8G1Nc1fXOeeChdNZijdQHQ+ywRUSqUDs8vLK8o1wYEBbLtJp0mMJ391Oo2asRrkl0aiUvE68fIrggZBVR0tt9dQxpikFyjC+LFX75YQLfjVrP5yVbI
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB721313.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Vm1CRXJrQ0NXL2VZODJIdStqcy9odnNFUitvT3V1MjM3S3Zqc0l2alFZK0RG?=
 =?utf-8?B?cnlYMTJUaDR3cDNmUThJQWFDa25DTUY1NWZFdGZMRFlheUNsNzA5TEc1MmUr?=
 =?utf-8?B?a0dtYStUSHNaaEVUa2xRZjNvdmhITjZrbEtoSWs5RXdCcXB3V0RMMzB6VVJk?=
 =?utf-8?B?ZWI5a3RkQXRZS1hWaDBmaEFVcDFMbmtlR3ZOakZpT3RiU3hXVUhJaVcxTm01?=
 =?utf-8?B?YVUyQ0FRdFhYNlJQWXZKa1g5bjJ6UzZUYklDVHZYRElSSHJGRytWdHpkaGx5?=
 =?utf-8?B?dXN2RzJXWndvbXhJbXo4Y0lwbFhSczlweEl0Z3NoS1BWYjZoWnByQXBuR2py?=
 =?utf-8?B?U1A3UERiVHA1WXZFQzdRS1RXdXJrVk12SEJ5OHlCbCtQa09jNWZqSGdrZGlS?=
 =?utf-8?B?TWhuMXNKMTM2YTI1d3dPWkdYT0pwNjA5U0FkelZxSDY0Y3d1c21CZ1ZNSElO?=
 =?utf-8?B?Z0w5RDBDYlIwSkx6Ynp3ZGNjb3g4TmVQRzJVUDMxQmt6aUxnNE1JMjBZR1VO?=
 =?utf-8?B?b2VtdUIzZXRoNytsMzVaRStWS2F3WmVKQlVnZ2Y5di9FdmVwOTY1dXNMZDM3?=
 =?utf-8?B?aGE1OCt1SEsrRUpXOTlndE5aVTJaRGxCQ1R6emtkS05YQ004ejg1TE5qTWZY?=
 =?utf-8?B?Sm1PdVdOV2JMTngzVnhxZmdIdEhTQ1VhWTFHZjhuTDJ1eEdOWkhxL2Q3OXEy?=
 =?utf-8?B?K3NnTUVGcGFkOW9vcnhqbk02OXVoOFJxaXluK0sxTUFLTDUxTUZJWktrNFZR?=
 =?utf-8?B?YUhuWXZoQXJ1NzFaRTI1SmxnVlQvS3VUMThYSTdoQXZJSHBxWnUzR0tLR2Zv?=
 =?utf-8?B?eVN5RHRjNmM3UGFxVmdEWXU4R0hnc1E4c1JETFpXOUJPSVM1SSt1Z3B6ZGJm?=
 =?utf-8?B?YitsUmw3NGY4eVlUWXYvV3lCQ2JScGtBQXp0N0ViZllVMDV1VW1oTmM1QUhW?=
 =?utf-8?B?dmxBdDlyNlloWG0rU2w2VVZGQkNxd1lPNEZxQ3dEUy9mSTFXSC9xZFVkN3V3?=
 =?utf-8?B?eXJzVEt0MUFDZkdzRm1BcHR0SFlNSjF0ekc5WUFTYTNMWjM4dzdDbUsxdnJw?=
 =?utf-8?B?MUc4YmpCV0NnMG05a1FxcnVCV0hlRVhsdDV0WC9NSC9DWVZmKzE4dGVzajdS?=
 =?utf-8?B?cTl6aU5JNytEVnR0YW8wUlhmRjRRaER2ZTNqd2NSeUxqTEJldDdhc0hEMXFr?=
 =?utf-8?B?ZGtMY1FLQit6WC9SRUJGWk5CVU52OEJrd0toZUFKRVR1ZHRVdXVseVRxWk9M?=
 =?utf-8?B?cGhFcDU5N2w2eStDc24rMCtsZXNYTFozZENWQ3U1OFN6ZWVUaEM1UjZOSHJi?=
 =?utf-8?B?VzVDRW1MazU0bjlrU0dmZGV1bjhmMnVTVEdWaE4rRVlnSTF2ZUpmRkNWV2wr?=
 =?utf-8?B?d2pOWUExdlFDQmlrd3FPVHk4Q3d5T0hLTlh5NDJWOURKZmhzdEF0WHFXS3do?=
 =?utf-8?B?N0h0cFNSSmVWRlJOSjdtNVhGSTBuekxZK3pScXpqVVRQYXBNa2FKdDI2aHR4?=
 =?utf-8?B?NGhRV25DVVU4OWlNczZRQm84RStMWi9mMktFc0dXOVpHTWdJQ09acWxCdGtH?=
 =?utf-8?B?ano5TlhualRWNjJYbnkvOGVhWktzOWtqSzRVSCtyRHo2Rm9jb2FNVUpSNVNt?=
 =?utf-8?B?Vm5FbHp1RElJbHgyaE5PQ3FPTGhUeXMwOEtSdmNtNTViU0dJSGVUazRLY3pU?=
 =?utf-8?B?UWx0bWpLRUx4ZmFxSU9ydktUUU9GMi9FaVcrNFNocDNyQVRiVTd2RytZcjZr?=
 =?utf-8?B?MllIMlQyeGRCclFzL0hQc0Z3eFBoZUIrUldsV0RkTXA2TktMZDQvbERhdmNV?=
 =?utf-8?B?bVdiRndSZHhJeDVxc0wxcmlmL3FnRXVXUnE0ZTJubHp5TlFya1FaYlRyM2c3?=
 =?utf-8?B?R3RJMjNFRlYrMUpObzhaUHRRR2NFVUt1ZTBXT1BLd3k4VHpiNHdQUW5tTWd3?=
 =?utf-8?B?MjhCYWd4VkpGdnlaUWl2M2J3RG1LV2dGUjE1M3VNNlpubXZ3NWRDdWtsTnZ1?=
 =?utf-8?B?aFNza1lyb28wRk8xaHVzaGlRc09hUUZvUTFmK3N5RGQ2V2VPU1h6N3Fkc2Jz?=
 =?utf-8?B?RFNabEVyWlkzREFVcmU0cFZFVHU2SHc0Q2Vscy85NHZEanh5dWxZL0gvYm96?=
 =?utf-8?B?OEl3c3RsZWVHY2R1eEppeXp3ZnVTQnpSR0svZGdmS0lWNW00d3NKVzVkTnZy?=
 =?utf-8?B?UzNQaGhtdjFhNDd1dnN0bmsrTFJvTlYrdFJVNU16d2RxUW9aUS82NWZVeWF4?=
 =?utf-8?B?R2lDYmpidkJqbHhrOTh2c3hmdUVYMlRsOVI0ZGJuemFKSXdKV21lSkgxSFVR?=
 =?utf-8?B?Yk9qZVdoMk5MTkQwTzVvQnVXVXlyZHVGK2FERHh3cUdYcmY0bFVoQ216L2I0?=
 =?utf-8?Q?/7X9WQfF/gSPMoEs=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: McvNNuKWCh48ph2VPR6ODLZJfbGQ2oiDgzK9GkQpDYqNqAjLrPGOK/lPbMlunxPkHjZ5lrzy5aK0bdwvLBwZdhm6OW+f36Y57v8J7kzdAXtdCXW83Cpzv+hwF3UzZd99RpLSCFW/F6ZYk3vPrlbOs6vMdofmAC4OUVW1byPvGpjSgWVACs+lBJtUMEcPOZm/i9tz3uxls008sJusWXWVAOTxuJlmwwG6O7IKRA4ljASl31ynOO5GxHdgo0dgI1x3WhryZhoCbr935XZcKnC9cOua+vVR5JZBMgOdCkIUSb4/i8KPdAIDM9UKWzFL3qOzo5NXLJqdmJDgGXbF83Pz+A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB721313.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c582082f-c65e-408b-7e21-08df59d90218
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 11:54:28.7725
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IExBm5FuZHEpetpT72LXwTtzgLg3ZRjZtLAOzrmCjudY0d6CmxR8awF2Ngqkaqda+zHISASUED/QJtCSj/0cOhKEZ76LNnncO6iNzUXDA4oEhqJkwrxp7iNz3ITHIo7D
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7785
X-OriginatorOrg: intel.com
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGZvbGxvd2luZyBjaGFuZ2VzIHNpbmNlIGNvbW1pdCBiM2UyNTBiZjkyYjdmZjU3ODIwMjgw
YWZiYzk3YmU1YWJjNGQ3NTA2Og0KDQogIGNoZWNrX3doZW5jZS5weTogYWRkIC0tbGlzdC1saWNl
bnNlcyAoMjAyNi0xMi0xMyAwNDo1NzozOSAtMDYwMCkNCg0KYXJlIGF2YWlsYWJsZSBpbiB0aGUg
R2l0IHJlcG9zaXRvcnkgYXQ6DQoNCiAgaHR0cDovL2dpdC5rZXJuZWwub3JnL3B1Yi9zY20vbGlu
dXgva2VybmVsL2dpdC9pd2x3aWZpL2xpbnV4LWZpcm13YXJlLmdpdCB0YWdzL2l3bHdpZmktZnct
MjAyNi0xMi0xNA0KDQpmb3IgeW91IHRvIGZldGNoIGNoYW5nZXMgdXAgdG8gNGQyZDU1NWY3Mjg1
OGMzNDAxZWQ4OWVlYTE3OWQ5OTA3NWJhYzMwMzoNCg0KICBpd2x3aWZpOiBhZGQgQnovU2MgRlcg
Zm9yIGNvcmUyNC45MC01NyByZWxlYXNlICgyMDI2LTEyLTE0IDEzOjQ1OjQ1ICswMjAwKQ0KDQot
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tDQppd2x3aWZpLWZpcm13YXJlOiByZWxlYXNlIGNvcmUyNC45MCBhZ2Fpbg0KDQpUaGUg
cHJldmlvdXMgcmVsZWFzZSBjb250YWluZWQgdGhlIHdyb25nIGZpbGVzLiBSZWxlYXNlIGFnYWlu
Lg0KDQotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tDQpNaXJpIEtvcmVuYmxpdCAoMTApOg0KICAgICAgUmV2ZXJ0ICJpd2x3aWZp
OiBhZGQgQnovU2MgRlcgZm9yIGNvcmUyNC45MC02MCByZWxlYXNlIg0KICAgICAgUmV2ZXJ0ICJp
d2x3aWZpOiBBZGQgQnovRm0gZmlybXdhcmUgZm9yIGNvcmUyNC45MC02MCByZWxlYXNlIg0KICAg
ICAgUmV2ZXJ0ICJpd2x3aWZpOiBBZGQgSHIvR2YgZmlybXdhcmUgZm9yIGNvcmUyNC45MC02MCBy
ZWxlYXNlIg0KICAgICAgUmV2ZXJ0ICJpd2x3aWZpOiB1cGRhdGUgdHkvU28vTWEgZmlybXdhcmVz
IGZvciBjb3JlMjQuOTAtNjAgcmVsZWFzZSINCiAgICAgIFJldmVydCAiaXdsd2lmaTogQWRkIGNj
L1F1L1F1WiBmaXJtd2FyZXMgZm9yIGNvcmUyNC45MC02MCByZWxlYXNlIg0KICAgICAgaXdsd2lm
aTogQWRkIGNjL1F1L1F1WiBmaXJtd2FyZXMgZm9yIGNvcmUyNC45MC01NyByZWxlYXNlDQogICAg
ICBpd2x3aWZpOiB1cGRhdGUgdHkvU28vTWEgZmlybXdhcmVzIGZvciBjb3JlMjQuOTAtNTcgcmVs
ZWFzZQ0KICAgICAgaXdsd2lmaTogQWRkIEhyL0dmIGZpcm13YXJlIGZvciBjb3JlMjQuOTAtNTcg
cmVsZWFzZQ0KICAgICAgaXdsd2lmaTogQWRkIEJ6L0ZtIGZpcm13YXJlIGZvciBjb3JlMjQuOTAt
NjAgcmVsZWFzZQ0KICAgICAgaXdsd2lmaTogYWRkIEJ6L1NjIEZXIGZvciBjb3JlMjQuOTAtNTcg
cmVsZWFzZQ0KDQogV0hFTkNFICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IHwgIDE0ICsrKysrKystLS0tLS0tDQogaW50ZWwvaXdsd2lmaS9pd2x3aWZpLWJ6LWIwLXdoLWIw
LWMxMDkudWNvZGUgIHwgQmluIDIwNDIyODQgLT4gMjA0MjI4NCBieXRlcw0KIGludGVsL2l3bHdp
ZmkvaXdsd2lmaS1nbC1jMC1mbS1jMC1jMTA5LnVjb2RlICB8IEJpbiAyMDc5OTEyIC0+IDIwNzk5
MTIgYnl0ZXMNCiBpbnRlbC9pd2x3aWZpL2l3bHdpZmktbWEtYjAtZ2YtYTAtODkudWNvZGUgICAg
fCBCaW4gMTc1MzA3NiAtPiAxNzUzMDY4IGJ5dGVzDQogaW50ZWwvaXdsd2lmaS9pd2x3aWZpLW1h
LWIwLWdmLWEwLnBudm0gICAgICAgIHwgQmluIDU1MDcyIC0+IDU1MDcyIGJ5dGVzDQogaW50ZWwv
aXdsd2lmaS9pd2x3aWZpLW1hLWIwLWdmNC1hMC04OS51Y29kZSAgIHwgQmluIDE2MDUxMTYgLT4g
MTYwNTAxNiBieXRlcw0KIGludGVsL2l3bHdpZmkvaXdsd2lmaS1tYS1iMC1nZjQtYTAucG52bSAg
ICAgICB8IEJpbiAyNzgyMCAtPiAyNzgyMCBieXRlcw0KIGludGVsL2l3bHdpZmkvaXdsd2lmaS1t
YS1iMC1oci1iMC04OS51Y29kZSAgICB8IEJpbiAxNTM5ODM2IC0+IDE1Mzk4MzYgYnl0ZXMNCiBp
bnRlbC9pd2x3aWZpL2l3bHdpZmktc2MtYTAtZm0tYzAtYzEwOS51Y29kZSAgfCBCaW4gMjI0MTcy
MCAtPiAyMjQxNzIwIGJ5dGVzDQogaW50ZWwvaXdsd2lmaS9pd2x3aWZpLXNjLWEwLXdoLWIwLWMx
MDkudWNvZGUgIHwgQmluIDIxNDA3ODQgLT4gMjE0MDc4NCBieXRlcw0KIGludGVsL2l3bHdpZmkv
aXdsd2lmaS1zYzItYTAtd2gtYjAtYzEwOS51Y29kZSB8IEJpbiAyMjY5ODU2IC0+IDIyNjk4NTYg
Ynl0ZXMNCiBpbnRlbC9pd2x3aWZpL2l3bHdpZmktc28tYTAtZ2YtYTAtODkudWNvZGUgICAgfCBC
aW4gMTczNzExMiAtPiAxNzM3MTA0IGJ5dGVzDQogaW50ZWwvaXdsd2lmaS9pd2x3aWZpLXNvLWEw
LWdmLWEwLnBudm0gICAgICAgIHwgQmluIDU1MTUyIC0+IDU1MTUyIGJ5dGVzDQogaW50ZWwvaXds
d2lmaS9pd2x3aWZpLXNvLWEwLWdmNC1hMC04OS51Y29kZSAgIHwgQmluIDE1OTIwODQgLT4gMTU5
MTk4NCBieXRlcw0KIGludGVsL2l3bHdpZmkvaXdsd2lmaS1zby1hMC1nZjQtYTAucG52bSAgICAg
ICB8IEJpbiAyNzg2MCAtPiAyNzg2MCBieXRlcw0KIGludGVsL2l3bHdpZmkvaXdsd2lmaS1zby1h
MC1oci1iMC04OS51Y29kZSAgICB8IEJpbiAxNTI3MDA0IC0+IDE1MjcwMDQgYnl0ZXMNCiBpbnRl
bC9pd2x3aWZpL2l3bHdpZmktdHktYTAtZ2YtYTAtODkudWNvZGUgICAgfCBCaW4gMTY3OTE4MCAt
PiAxNjc5MDgwIGJ5dGVzDQogaW50ZWwvaXdsd2lmaS9pd2x3aWZpLXR5LWEwLWdmLWEwLnBudm0g
ICAgICAgIHwgQmluIDU1MDIwIC0+IDU1MDIwIGJ5dGVzDQogMTggZmlsZXMgY2hhbmdlZCwgNyBp
bnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQ0K
