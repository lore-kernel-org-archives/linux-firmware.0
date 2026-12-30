Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA2F606A682
	for <linux-firmware@archiver.kernel.org>; Wed, 30 Dec 2026 06:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGlEidx+
Received: by smtp.kernel.org (Postfix)
	id 34E611F000DA; Wed, 30 Dec 2026 06:53:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798613582;
	b=qbS3LXN8/FC9O/XeEUN6obkGFYOuAo3XE7ljY+m3kkJI88yeVXbfGaQuUyb6aQBNvxHS
	 ptkWcQDdfsC72qtenFYQP9+rhpxV7yqXQFrfKjBXWCzTd1u8S70jk2muEfwwyLxB9xYij
	 HSDvVsFyJvOnjfXTKdwtHMsGeMmgQSZbnzJ69gk80tpvaOIubDw0LDrmH2Dca5DtJlh7L
	 DQwc4oWlUJKWpjU+KQHLSHcz9+K2FIO+JAwRek1b4uzbpA1C1E84q3Wkd3Bg4jMMl1dXM
	 6cVG8ikcrxkFbvi29fW6rWXUvXwHPJ6AdueR9ZzN16p5kTc70FeoqctAPifn8dSNu7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798613582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Content-Language:From:
	 Autocrypt:Subject:In-Reply-To:Content-Type;
	bh=gAqBPqbvF+FpLKl515bbCanWhvD/z4eNfk0NnMeYGC8=;
	b=i7CyDLsw39c83mNGLf9tbM17IPVOYWUsOgP5RGEXuj/iGOvmr3yLlnpH2hcQpDaMXlo6
	 KFIUGZZXNDFIBk2rh/gCHC4c/dxDRf2fmzzRkUoxRjoxvrR9zLXIddEwwTLYPBjCBKE91
	 GEuoNaYvzBkV3lgWysyo7xUEGGYYZ9mlQqpdI6kQYxbPuUumMduQK+8d+e46pm+li4Crn
	 PoLbQlwnbcGt158mUHjoJaBxLTjLu0dz4E8fH83U3Z7VVFnULn/NvqMk9gcQV8zVoSZnb
	 ISyAaBIZfX036ZSUlvb0zef1uJB5IIs0eDYUOGjSPQihb0nlFnmAmYvC5ZJ8PP0EghA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGlEidx+;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DFAE1F000D9
	for <linux-firmware@kernel.org>; Wed, 30 Dec 2026 06:53:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGlEidx+
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 9DFAE1F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so4575087b3a.0
        for <linux-firmware@kernel.org>; Tue, 29 Dec 2026 22:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613581; x=1799218381; darn=kernel.org;
        h=content-type:in-reply-to:subject:autocrypt:from:content-language
         :references:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gAqBPqbvF+FpLKl515bbCanWhvD/z4eNfk0NnMeYGC8=;
        b=WGlEidx+UXJJlrU5ORvjTZaVt99aocTWlwQV/QhPK6kBcvfnD7nyt7ib6ojr7W5LME
         vi2bGbe1/eKjGHJUym+QlcXCCswubUUI+76Jbcwgn5gIH5AovaTDPMT013AORiZW2aN9
         sN7F9SaWLiizkx9CVG4/0spFZgHbFeFGZJ2X/sizlCUC2xdf5QpmlTtx6ejvFEyI5qFW
         f4wnDaBEn0EzcTxXAn59dVJwy2y1O79ZfOAVb6alh1EICaqHYzP4eCNwN7LzIqRBh+H+
         II4dYECe6TSYLY03kNKirVd254xSS8FAlLCkGCFsaPLT82hQGIW8U5qgK3dzoSk3gJw7
         1Y4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613581; x=1799218381;
        h=content-type:in-reply-to:subject:autocrypt:from:content-language
         :references:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gAqBPqbvF+FpLKl515bbCanWhvD/z4eNfk0NnMeYGC8=;
        b=26Xatukrt1T9G49vluCevZxZynpgSSGP5QSgxfRFH3cY8ZIAPZYcpfFLCh4VJP17DJ
         twfrZq1dk/URUl44eeyARiaCPYy+9UwgYsg7GPA1ERkQWuPP03hW+fnPZqdj+hrOvjUm
         XxbauPUd9jE7ho6zpQibJCJtkyvwLwQUqfdMPPJkPfABo3KgQr+icOP5i/tF55+XFGy8
         w6UotG3kw7YklEl8xVxcfxACPP3kIVsfZ0GlOzE7IyzB1PG3sh4TkYmF6ktM9hLGGmjm
         a9lUxGyJykNHqbimW+V9dFZ5BFLnQkCkdWVUfWdy9uNJ6iI3Kdv7+rn5CcSXC8tY7tf+
         dbDA==
X-Gm-Message-State: AB4q+uE2YgJG89NQzFJK7t/xqpIOQWRg84myMWH6DGR2KAE6yM636EDD
	yv3WQNrBbCkKF7OdHUDyXD4w3It3RYL16QspXHO/0vfIiLOhnxlI0ApV
X-Gm-Gg: AZFdTZcOIfTrcbWDiqNC4drozxn2FY9OicupYIFL4fDpOKT4Syr5RB98MDaUglgc2IM
	eYEaCqXKCYurkHex9prb/+LWsdrmfl+GKYI+XIdiiIRA3vxnTGZPg/abFgN9jAgB6qBEH5z9+zF
	ZT9PDA6+RvPTgLpFVPZUHaWl+X5zA4rbdSvNujzZj+5lPmXnvCq5l214oIMyY3ktPKXdQaWKpt4
	9g9j0OnolbCWjHcoNHwrGHgbrAT4y80nEPSlGZDC50+t73onamcb2SAkCX6BSFzTC6cJ568AtCB
	Qj94ZTJCLHX93bbvAqzaecGGGX8GAK2/omLSiTsbEVdKliMcnAPmvDx2KobOd/1uqsjeySJBd4g
	dwN+Oxek2r/2REnSQG/0Hc0+qVieH0wR577TUzcNMyXFJ1ELx77BtGwPjVkG1ua0c5TK7wvDkjA
	oYS5FuVzVRuHEGIqSUhUrIMZKTHd3+IDGVhcDBc0hEEclfokon2kkFN3ngHXeDlZz83vSUv2loX
	Koh8ovvUN0DP7kX0KAG03/AMSR1iNUjrp5DT0b0Zar4jOw8VJZMrVZs9g/izplJXYEmttvVNGEl
	OjDGRaMa+Y8OKO3PK2d2AIsAW5fqftG8QHQmAWjOR533N3l64SNg1gTf4iMjvxWu5+ghuTCGoBJ
	Kw6z4P4W80A3Q/DQe6CW1wt/Cr51Dmhjcsa1WLf0rbF6RQaQ=
X-Received: by 2002:a17:90a:eb03:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3bbbb7c28ddmr14680149a91.34.1798613580720;
        Tue, 29 Dec 2026 22:53:00 -0800 (PST)
Received: from ?IPV6:2001:8003:3317:cd00:126f:d9ff:fe1b:e2ef? ([2001:8003:3317:cd00:126f:d9ff:fe1b:e2ef])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm14493382a91.12.2026.12.29.22.52.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 22:53:00 -0800 (PST)
Message-ID: <c3ef3d1e-6ee3-4045-85c2-dde210b39959@gmail.com>
Date: Wed, 30 Dec 2026 17:52:54 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: pietro.terrizzi@suse.com, ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>
References: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Language: en-US
From: Ben van Leeuwen <thepenwing@gmail.com>
Autocrypt: addr=thepenwing@gmail.com; keydata=
 xjMEah/CEhYJKwYBBAHaRw8BAQdA31wZ9RGep/hLVRCtqWSSNj+7/28AAxQJV1Dp5qWiRcHN
 NEJlbiB2YW4gTGVldXdlbiAodGhlLXBlbndpbmcpIDx0aGVwZW53aW5nQGdtYWlsLmNvbT7C
 kAQTFgoAOBYhBDlJYSxLWKk/Pc10iKEUIGiReLkHBQJq4uZkAhsDBQsJCAcCBhUKCQgLAgQW
 AgMBAh4BAheAAAoJEKEUIGiReLkHKkcBAL+6nE5OOUmOD8h/7zUx9X1DBQajB2KzoxCmYPOr
 2FY1AQDKnb39pHhwpHHxpxegdFxTklrs1/r6beM2rGG1LKzmD844BGofwhISCisGAQQBl1UB
 BQEBB0DfSboch+/2+T5yAFQ+qy+MzijA8boguIusSenVZ0fXVAMBCAfCeAQYFgoAIBYhBDlJ
 YSxLWKk/Pc10iKEUIGiReLkHBQJqH8ISAhsMAAoJEKEUIGiReLkH7n4BALWmGwDM6Xe/+oxr
 kuADaEb8Vg1XOL1Ao/7u1MhLBW1sAQDApRJCoYxxfnSa1tR4VQlHvTOFaF2r9oMaXq28iHca DQ==
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
In-Reply-To: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------TA6Y7ET0dhRYixpMhTtXiVma"
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------TA6Y7ET0dhRYixpMhTtXiVma
Content-Type: multipart/mixed; boundary="------------YXa0kp0jpB0xtLvr6l0omhtW";
 protected-headers="v1"; hp="clear"
Message-ID: <c3ef3d1e-6ee3-4045-85c2-dde210b39959@gmail.com>
Date: Wed, 30 Dec 2026 17:52:54 +1100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: pietro.terrizzi@suse.com, ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>
References: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Language: en-US
From: Ben van Leeuwen <thepenwing@gmail.com>
Autocrypt: addr=thepenwing@gmail.com; keydata=
 xjMEah/CEhYJKwYBBAHaRw8BAQdA31wZ9RGep/hLVRCtqWSSNj+7/28AAxQJV1Dp5qWiRcHN
 NEJlbiB2YW4gTGVldXdlbiAodGhlLXBlbndpbmcpIDx0aGVwZW53aW5nQGdtYWlsLmNvbT7C
 kAQTFgoAOBYhBDlJYSxLWKk/Pc10iKEUIGiReLkHBQJq4uZkAhsDBQsJCAcCBhUKCQgLAgQW
 AgMBAh4BAheAAAoJEKEUIGiReLkHKkcBAL+6nE5OOUmOD8h/7zUx9X1DBQajB2KzoxCmYPOr
 2FY1AQDKnb39pHhwpHHxpxegdFxTklrs1/r6beM2rGG1LKzmD844BGofwhISCisGAQQBl1UB
 BQEBB0DfSboch+/2+T5yAFQ+qy+MzijA8boguIusSenVZ0fXVAMBCAfCeAQYFgoAIBYhBDlJ
 YSxLWKk/Pc10iKEUIGiReLkHBQJqH8ISAhsMAAoJEKEUIGiReLkH7n4BALWmGwDM6Xe/+oxr
 kuADaEb8Vg1XOL1Ao/7u1MhLBW1sAQDApRJCoYxxfnSa1tR4VQlHvTOFaF2r9oMaXq28iHca DQ==
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
In-Reply-To: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>

--------------YXa0kp0jpB0xtLvr6l0omhtW
Content-Type: multipart/mixed; boundary="------------LuhZNF7CLIreaeXXFN6h6jCn"

--------------LuhZNF7CLIreaeXXFN6h6jCn
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGksDQoNCkknbSBzZWVpbmcgdGhlIHNhbWUgZmFpbHVyZSBvbiBhIFRoaW5rUGFkIFAxNHMg
R2VuIDIgKDIxQTFTMEZRMDAsIEJJT1MgUjFNRVQ2MlcgMS4zMikuIE1pbmUgaXMgaHcyLjAs
IG5vdCBodzIuMS4NCg0KV2ktRmkgaXMgYSBRQ05GQTc2NSBbMTdjYjoxMTAzXSwgc3Vic3lz
dGVtIFsxN2FhOmUwYmVdLCB1c2luZyBhdGgxMWtfcGNpLiBLZXJuZWwgaXMgNy40LjAuDQoN
CldpdGggbGludXgtZmlybXdhcmUgMjAyNjEyMjQgdGhlIHByb2JlIGZhaWxzIHdpdGggbWhp
IC0xMTAgYWJvdXQgMjAgc2Vjb25kcyBhZnRlciBwb3dlci1vbiwgb24gZXZlcnkgY29sZCBi
b290LiBUaGUgZGVjb21wcmVzc2VkIGF0aDExay9XQ042ODU1L2h3Mi4wL2Ftc3MuYmluIGlz
Og0KMzU1N2E3ZGQ4YmM4MDBkZDg0NGYwNmQ3YjI0ZTMxYzA5MWQ5ZDdlYTBlM2JiOTYxNjFh
ZGYwODYyYTc1NWRlMw0KDQpJIHJlcGxhY2VkIG9ubHkgdGhhdCBmaWxlIHdpdGggdGhlIDIw
MjYxMTI0IG9uZSAoMy42NTEwLjQxLCBzaGEyNTYNCmUxMmIyM2RkYzRiOGQyZDJhMTBhNjUx
YTVkNmZkY2QwMGY2MGZjYWU4ODRkMmNmNWRhZDE3NjI3MjExZmNkZmQpLiBFdmVyeXRoaW5n
IGVsc2Ugc3RheWVkIG9uIDIwMjYxMjI0IGFuZCBrZXJuZWwgNy40LjAuIFdpLUZpIGNvbWVz
IHVwIHdpdGggaXQuIFRoZSBsb2cgc2hvd3M6DQoNCiAgIHdjbjY4NTUgaHcyLjANCiAgIGNo
aXBfaWQgMHgyIGNoaXBfZmFtaWx5IDB4YiBib2FyZF9pZCAweGZmIHNvY19pZCAweDQwMGMw
MjAwDQogICBmd19idWlsZF9pZCBXTEFOLkhTUC4xLjEtMDMxMjUtUUNBSFNQU1dQTF9WMV9W
Ml9TSUxJQ09OWl9MSVRFLTMuNjUxMC40MQ0KDQpUaGUgY2hpcF9pZCBhbmQgc29jX2lkIGRp
ZmZlciBmcm9tIHRoZSAweDEyIC8gMHg0MDBjMTIxMSBpbiB0aGUgb3JpZ2luYWwgcmVwb3J0
LCBzbyB0aGlzIG1heSBiZSBhIGRpZmZlcmVudCBjaGlwIHZhcmlhbnQgaGl0dGluZyB0aGUg
c2FtZSBmaWxlLg0KDQpJIGNhbiB0ZXN0IGEgY2FuZGlkYXRlIGZpcm13YXJlIGlmIHRoYXQg
aGVscHMuDQoNCkJlbg0KDQo=
--------------LuhZNF7CLIreaeXXFN6h6jCn
Content-Type: application/pgp-keys; name="OpenPGP_0xA11420689178B907.asc"
Content-Disposition: attachment; filename="OpenPGP_0xA11420689178B907.asc"
Content-Description: OpenPGP public key
Content-Transfer-Encoding: quoted-printable

-----BEGIN PGP PUBLIC KEY BLOCK-----

xjMEah/CEhYJKwYBBAHaRw8BAQdA31wZ9RGep/hLVRCtqWSSNj+7/28AAxQJV1Dp
5qWiRcHNNEJlbiB2YW4gTGVldXdlbiAodGhlLXBlbndpbmcpIDx0aGVwZW53aW5n
QGdtYWlsLmNvbT7CkAQTFgoAOBYhBDlJYSxLWKk/Pc10iKEUIGiReLkHBQJq4uZk
AhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEKEUIGiReLkHKkcBAL+6nE5O
OUmOD8h/7zUx9X1DBQajB2KzoxCmYPOr2FY1AQDKnb39pHhwpHHxpxegdFxTklrs
1/r6beM2rGG1LKzmD844BGofwhISCisGAQQBl1UBBQEBB0DfSboch+/2+T5yAFQ+
qy+MzijA8boguIusSenVZ0fXVAMBCAfCeAQYFgoAIBYhBDlJYSxLWKk/Pc10iKEU
IGiReLkHBQJqH8ISAhsMAAoJEKEUIGiReLkH7n4BALWmGwDM6Xe/+oxrkuADaEb8
Vg1XOL1Ao/7u1MhLBW1sAQDApRJCoYxxfnSa1tR4VQlHvTOFaF2r9oMaXq28iHca
DQ=3D=3D
=3DjWga
-----END PGP PUBLIC KEY BLOCK-----

--------------LuhZNF7CLIreaeXXFN6h6jCn--

--------------YXa0kp0jpB0xtLvr6l0omhtW--

--------------TA6Y7ET0dhRYixpMhTtXiVma
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQQ5SWEsS1ipPz3NdIihFCBokXi5BwUCazSqRgUDAAAAAAAKCRChFCBokXi5B3/z
AP9RKYZIRAa9CZC4fmDPD+tFZ4YiEMMCWxLRVaw4Ze7JJQEA8FaXHaFZirodJ10BTjiqh3ILV/27
xidhWZgXZz4SbAw=
=soZf
-----END PGP SIGNATURE-----

--------------TA6Y7ET0dhRYixpMhTtXiVma--
