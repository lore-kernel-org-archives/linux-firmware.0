Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437E8606A335
	for <linux-firmware@archiver.kernel.org>; Tue, 29 Dec 2026 12:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dI0q40C
Received: by smtp.kernel.org (Postfix)
	id 3D5F21F000DA; Tue, 29 Dec 2026 12:03:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798545796;
	b=Z6hsIlq0wb00gGvAQDZk7qaiOl2CoPiBcuew9Z3k+6U6WhxJ6oq4M6MvXhyib1xr3mXC
	 Q5cqoXHqiW4oOloW0LNyP17ZPVI8xmAcvP3swiIa6eVnLTTo/kZ3WBE+4rcpWH2HmfEzV
	 Bw5VG2J6N2IEMbXKTba4aHLERWXzxGUTGVkTC7mOafx1M3HUX5sIH6pJi1np/UT0gsmZS
	 dezMjmV0FRAotf11rRiAyAb+vD+aUx46Na9bEUXIAXPVkg1w/Z3UEXwuZV2+TpzBkYa4I
	 hbdh32iS9fxtXryBUy8o9D/ECzBc7gY4183ctHTZKK+WpP+x0NpCXQyx+j5pHuStghw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798545796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=D7hRXCTjER/PgHz3+yJZCNV6YCptC7X4YYIel7lnNkk=;
	b=cBjedAuGNnEoSRlpX5iEaqEvv3a4pUraLA9uc1B45gX/xt5Kx5Vg94relilZgw/NIvfX
	 +G+ypjug4Ng3Rb2oC0ZV36NrmCQdy0+fFXhhj2k+9DVFFeURbSyM7bnAiSNS6NYPPz385
	 5rpIY3zskAizNvDHAM9Guw6zp402w4vQgPwOF/Rnnv1IXvWFSrOJVGQ8cEjmw1zomnmea
	 sO4BXjTuyjMKfl/VexwVhX2qX6bKv6lk+VNrPgPxjZkjQFeiSKAN5F5wx81omksqzhhZX
	 s2YOpoI9X0UwXsaD6cngOeMR1oVVkbouhOcq6FYqdIALOQlpu4YtEYNEILIJwbDMTfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dI0q40C;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A39B21F000D9
	for <linux-firmware@kernel.org>; Tue, 29 Dec 2026 12:03:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dI0q40C
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org A39B21F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3c344338b16so55381541fa.0
        for <linux-firmware@kernel.org>; Tue, 29 Dec 2026 04:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545794; x=1799150594; darn=kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7hRXCTjER/PgHz3+yJZCNV6YCptC7X4YYIel7lnNkk=;
        b=0dI0q40COr3kylGkHe2hpm7YrQnpKiQ2btcXntjgETbp6E4uKRwj0oSZvyzm7HzrvP
         ig8QwuG2ufjL5/8Zs6123UhalMGmAiKFtDomtLp5218pF8Sym2VocM7WyFpeXdoWJqhC
         aOo712k+QSrg6eyoUiFPpZSOS9gM20ZVnKfNBx6VOhW5DLWxMUqRzz8JUGhnRDRE3EWN
         etenubEu1pO71eo2y1mR5qXC6rZOCsyE5rqCfHwVgZHy9lqaJ52FOFq2HkgIr4up08W4
         UAaEExHR/D1Mm7LZ4V/F1FeDN5RdtJjbXcP4HM90wANJGX3aUIIcx8TMVBRuruRYHLyL
         ceHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545794; x=1799150594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7hRXCTjER/PgHz3+yJZCNV6YCptC7X4YYIel7lnNkk=;
        b=jeWwC71OtdwdNDmT3TBj4cKZkUX4TRZGPXFl51QZYFfBdOehpwbHh9ZUYFSQtQh8kg
         WF2b+4l2SrTW6DrrtkJZzImoAxR7/4P+CU5iGGdIg1azoSYdwTmAINLFX+V6IJRNaC06
         AMiBoVuMTpF/DI+nKngLoHToIYC2uLuVcVFFqh+JY7tPE7YqfOJ++hCIXRvu1jc5dNVB
         BkiQY9Spi8zu5ifvd7kORIZ6CPtRQW9Cmu14TrqmE6WC8sFueobosi939NgfHXiXq6og
         Tp8h1XXX4jea3a+JKUcv1svQoFDuGbjcVnAiCZXES41D/CsecrogXcuzB5RSxQlvNeIf
         t6SQ==
X-Gm-Message-State: AB4q+uFrL2keMrDE+aFvUxV9CgSpi1Ei2Bh8wiYVFPwZiBKShW/xQNRF
	JnCbrrR43V6mI8pJB631WgqPWXWcChGYMmLkaB0b5szlclFkEkB49Fi/
X-Gm-Gg: AZFdTZdEKPqhieo070uWDzIaGNkYuxXU3r9faC/DGb32SJqisdJHKhal1i5eCsjksoT
	Ddz+kDuYGJE/IscfbMgT3SBL1tk1tdLyHZq0qTB1Aw2TQxsJNdl/2eAwziEZyj8U8uuPTaqN7mj
	X6Y8Kpz1UQnjMZlX5mis8WwjzfjaK9tAaqGQkXIH1SFSKydPZMHFO5wnIABmGCkYRgSxlnPH9ly
	Egu9Zr4/6quGcLA67wGm5NUnaBLD0wz3mDrjNXaZdgDS5fRRctjNApJ8B6GFffmjZFP/fi4M5CT
	RNE3FcIax+RZzNne2KS/4JZZEzG01AgK3fv5D6TtdLK3xbmbBOpqLimWkaJTqEnNmpLvIgTlQid
	cbq2757xK4G6UlLNcU5QC0GuLygIFplg0t10i1MSN7d7YoteBT3DVC+zSTLhoKhBVEGUlWALx9d
	Ll06eSg265lutzSoV37h8+9AmSpQj9K1Ex9yVWHgjjUO5YDb+n9wnxOTZReuwhoHt/6q9sgLgYB
	IZxKwZ9+9Ao3gWsLTn/4FC56SCWwbD+Uzy2GJpl5HynLcnb4e7nmOL51ZW4aEls5ZTuCoEoC9wT
	YcO7VIm/0zfcysGCpQXtX0aZDYZWaR68RsaQXtqVkX4mJjshvfjSOM2gQLWj8AwAItdrmr0Sc3s
	ORwr/C3tTog==
X-Received: by 2002:a2e:be09:0:b0:3b5:24b7:28ec with SMTP id 38308e7fff4ca-3c2519f4247mr42427981fa.1.1798545793534;
        Tue, 29 Dec 2026 04:03:13 -0800 (PST)
Received: from [192.168.1.68] (host-93-124-126-216.dsl.sura.ru. [93.124.126.216])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3e2csm33377141fa.29.2026.12.29.04.03.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:03:12 -0800 (PST)
Message-ID: <03ce69c8-352e-4229-a91f-db11b8fab6dc@gmail.com>
Date: Tue, 29 Dec 2026 15:03:11 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
To: pietro.terrizzi@suse.com, ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>
References: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?B?0JzQsNC60YHQuNC8?= <detopuse@gmail.com>
In-Reply-To: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

 >   ath11k_pci 0000:02:00.0: failed to power up mhi: -110

I can confirm the same failure on an HONOR BMH-WDX9 running Arch Linux
with a Qualcomm QCNFA765 (17cb:1103, subsystem 105b:e0cc), WCN6855 hw2.1.

Wi-Fi kept working after upgrading linux-firmware-atheros from
20261124-1 to 20261224-1. It first failed on resume from s2idle
on 7.3.6-zen1-1-zen. The same MHI timeout then occurred at boot
on both 7.3.11-zen1-2-zen and 6.18.71-2-lts.

Downgrading only linux-firmware-atheros to 20261124-1 and rebooting
was not enough. After a full shutdown and power-on, Wi-Fi worked
again on 7.3.11-zen1-2-zen. The kernel log confirms that firmware
3.6510.41 loaded successfully.

Thanks!

