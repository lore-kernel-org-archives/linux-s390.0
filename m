Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439473;
	b=g6J0DGiPapTfh4UzsHDXEdGjFFwZE0Cp51roMrZjGM0lpb1nfBRCtiKD6KoutlbSHSuV
	 K463T5hf6E1bTB8DxksRqGnpy7sxRFAXn7TA92aB1vc3VWJayo9GBdnz4UId4G9nIVrwE
	 D2mbX9hlwmcKlC/PW8mJvMzIwtlnxCRRZ+M4Mp2zVa/GOcNtyggWgmNFcapKcoaSi3IPO
	 nJ0ii76H2Dd5kUsMqAEXKSAevPXvxHF6gJ4DDcVHFLT/jOJg604mVsoqtcdz3HB0x4MXM
	 s8SPwFMDCaQEfRRDchZIDtdTZftsjRWn0WmYU1LzpOfaSlKvpC/8hgIKRoVBNBoPEyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nW01IEy6512ZvYlTosBv+39bexoo2pI08QTp+RTrfPI=;
	b=wstBjlteWDiIpA7xHte7yONOO4i/fLwQ07wNdk0FwJ7t7XWKIFa32IElNptZkUF4My5+
	 zR+Sb2yBQrEIg5Zt2dcrifatawFauXsPCbtkWDeVSL+vx26D8p+eX8UZnRUZWv+5NWKsS
	 UDe03satr3MTXVjftm18lT+C+UaE+CpqyUy1xWv0Z8HZNFogk48RuCQBgmSRDeZJF5bJs
	 vcHp4Ej90FYtE57Ixb3f97zhsjB+Gi+73jg1Zb1jpu9aAkG2XDRRk3m7BziA6Jb96YeJp
	 YppAIUPVA2b3KxNVEK+nfomwHDTYVLyDYH5JPsJo+WWRM6ozj+u/SdozH01+9aFnkWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahnHUWHj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EF9606A31D
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 16:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahnHUWHj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27D3D1F01562;
	Wed, 16 Dec 2026 16:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439473;
	bh=nW01IEy6512ZvYlTosBv+39bexoo2pI08QTp+RTrfPI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ahnHUWHj76gnLXN5ye4dpfh0biFhQHjIVai5j4IrqvafzNpTkHt/zsIA9E9iiWd9b
	 sZZIdvjPn96HOyMnTxpjVXFKTPVKTKqpLR1x13bDZtu53b+Asn5uid0Tspl0s73PHC
	 5Rz8O9DGiAz9Ej1IG0jmf0qh6qUvC48z2G74mslh4wVHnePlMnCQlGxHZdKSgK3ILc
	 USIYsyl8KW38mKq4GXIjug5oVA26BKkPwPnNblOZGRwAin45iyCFAZThqb0eEvxfzw
	 n1dNgXAh+qvgC1iEeW1wcYB5v7NbXiGRbW2/r9/jFm/YPRNAIJcBTohlBO/4jcwu0A
	 jr750FMc/5Axg==
Message-ID: <sashiko-outbox-273512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] s390/dasd: Restrict discard support to virtual DASD
 devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Haberland" <sth@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216163444.1812752-4-sth@linux.ibm.com>
References: <20261216163444.1812752-1-sth@linux.ibm.com>
 <20261216163444.1812752-4-sth@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:44:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/dasd: missing Fixes trailer for unconditional FBA discard
  enablement
--

commit 0086185c51457f8af4d5c716c0c40edb3ee7befc
Author: Volkan Unal <vunal@linux.ibm.com>

> s390/dasd: Restrict discard support to virtual DASD devices
>
> Enable discard operations only for virtual FBA DASD devices with
> control unit type 0x6310. This includes:
>  - Virtual disks (vdisk): Discard triggers page release in z/VM,
>    allowing the hypervisor to reclaim memory pages
>  - EDEV devices (SCSI/NVMe): Discard is accepted and results in
>    zero-byte writes to the specified data range
>
> Physical FBA DASD devices (CU type 0x3880) do not support discard.
>
> Reviewed-by: Mete Durlu <meted@linux.ibm.com>
> Reviewed-by: Stefan Haberland <sth@linux.ibm.com>
> Signed-off-by: Volkan Unal <vunal@linux.ibm.com>
> Signed-off-by: Stefan Haberland <sth@linux.ibm.com>

[Severity: Low]
This fixes unconditional enablement of DASD_FEATURE_DISCARD for physical
FBA devices in dasd_fba_check_characteristics().  Should this include:

  Fixes: 28b841b3a7cb ("s390/dasd: Add discard support for FBA devices")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216163444.1812=
752-1-sth@linux.ibm.com?part=3D3
