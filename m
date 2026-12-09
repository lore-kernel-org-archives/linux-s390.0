Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803099;
	b=dtBsjmLMLif9fwYAyFH1EDc9mN8Q24HqSGw0kAyNZsqZ9FC73uIcIenx/Ir4W7paZqNR
	 +bbAqq/arxXGTRwBawGORMKsHulfPBp7OZOI6IRr+r1hecR7DfjHfUOtpPIRgQJrz9aVC
	 IfjbC3mPHQNdpq4ar54tv70+cheUJ71c2fSUwRNsj5n+LGcdG8eo7QHUxr+DXiNYpkZ6M
	 U+KHUH0ZvOVIWMDg5OUzb0XWMKqYv1iMSuaxblPWKKy3kVtY+JWsMnPgIjeLBXP1x1UYw
	 Dx2h/SXejlIYJdFG17R7N9GCLdEizOVEHgWvqYLiy7b7/CHkSuZgrhJ0V/tXKK9nUYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DuEOhtUN+CMlbfzaLY5EbN1cssIpXxtMWGc3WeM7upA=;
	b=NYKEVU/qqSz2JSJjCFqLiRDOUHTpTiol1UoAxQA4GuP3Ydg+yGQz8OHlpXHh3utxvvSr
	 cqh5aN1ewyawtmangcndflEXc2oAv7HGbPSSJUUQv1BgiKOcWaKSPHkqfpikJjYhZxgQY
	 S+Oad+T9CDqgzDdD4B3sgvf6brK7Wt9t3s9bDwSn3ALtdu+nm8x2oiNAED4hHxMkcdU4a
	 JAs20krvxfDeCX/nkNL412Diaqh6MJsmd91DCrqi7gMoUNlMAxmUOZouTAx9/e+XbRHVL
	 pQIc6pAxXYb2Z/7RpNcrMQ9NmZtBGSG3b4oDoOsmd01kLB6xwbRLw3+0k870leL1Fbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UpCInETS;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB3A606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 07:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UpCInETS
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so6315855e9.0
        for <linux-s390@vger.kernel.org>; Tue, 08 Dec 2026 23:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796803097; x=1797407897; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DuEOhtUN+CMlbfzaLY5EbN1cssIpXxtMWGc3WeM7upA=;
        b=UpCInETSQ7PDdijAqLxMgMr46w/kICW0niEEL8PdbTKDcgOmCxb9Ont3NunpcD60zT
         YF6iVRxtqRqUIUflYR/uA6OKrfKVgr9h2ALZ6iGqtn8OrCiX4wZFZzmePhMt4ViIc96F
         dKPemKFwNMrcLk3gpbI6LdRztN6uatF8h5Xv2iM8n2iz2mn6yo3LQAHj6sbB1OlsiC3Q
         hGUY+1qiC+HV12HqTMqBaFxn6kFUjXsKabHqty7mPo2sizcCCmehsGydT8akd8vWkpyC
         EnOtuLxiNwKEG2QnV1pzOq1em+AZL7BXDpf6BxKPxhTfybQPlDewfDm6lGcOHkxdl4Se
         lTEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803097; x=1797407897;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuEOhtUN+CMlbfzaLY5EbN1cssIpXxtMWGc3WeM7upA=;
        b=xWXNgsH/lWhAYgQeGTYdmMvPo9QbsXSUaQuTdegUQ+xb7GPjwn4MgLIaMXac2QOgr8
         q9gU8tFu3K9Wxn20cqHKPjK5RehJafB70/cXJd899eznISKOQPCHrWvkqFe6DXBg/omP
         S9si4hBo0Ms+pduK2MwQN1LSmodtCCRfwcUu/IRUzF58U2OVQgx8/bOFYkFLMPhZzYCA
         IVYeSMv43W6s6J0sEOYIfDqpotwBgqMsi3yxhloLqOHIAMEZ2vYHLDGud2tLRoaq/g+f
         yxqz5uG2oLTfmC6wvz3M8wZryI1EQvrdQr97Qn/TQdtO39Zpt/bT3j/UhmemkW62P6rX
         1ipg==
X-Forwarded-Encrypted: i=1; AL+hErG3RUKIuDJvpTdbQ+/GNquEMViFwrfYBf7SwOID8GnjkoEsHwjeOIk6DfKh2JvfF90SsIF+duqM3sNe@vger.kernel.org
X-Gm-Message-State: APuU4Z8Zs8d/dZxlbxR7Io+IiRp8LF10cXop7QDhN1SVSCN0uZ6xm546
	6npzJsF1u8yeSeUzfeD9PUlT07o+KT4kRaPAhwspEN9fpx4JuQO5CUxXHkpnyE385VbznXYoFSI
	/p276Acw=
X-Gm-Gg: AZFdTZdJW1P6s1ORG75Uw7lWBSFqAL0gkbH1irFlCXtUJ2wOaqRNaofIyowT6H4OZdN
	Vw44Djvc7YEIuzR99MCHZ4y8TM6j36ZAo98MDtvrsIlE42Hki3e2oTI9TK3nHUHz1UXeeuZTa9H
	SkNuwsXhaHmmeA7hohSMpL//3w6LrB0h2o1hdqZMKrwkyo2nrmrodMYtFVAqIAUfa6LdFWZHjfW
	RgZjIgjx7Urd+xsoQ3GVOWw4oTzyP1/teKMd3Pi8EmAqVILOBRKzt4tp3SGOHvNFxsK9sQ9B91j
	zE8hq8ePYfA/beKPnzK0BOaMLqessnG/HmYL/tWnQ60vm/agMq0lYWA+nSuanCNsxaqGnH5tN5H
	qE0WWXjF1MfSEqOLidjrLMhpIV7DATJuhKzzixd846p0dH5N2kdc5ZYHbBkeW0m4Aqg+1nUKl42
	/+m0EUD91kp+fnoir+GCl+UdL5k6MPUpnEHoxcELumHa/3Ja32RCf0Gq70vB5e5yUY1WHtR56cr
	a37MhoWjSkIcKUdKhlVni0Px43Z+sb6nQeEqQk7dwun+hXzLlacaQC82TWtb5i3NGbvm9c4wW09
	LK1UIdpiJLop6QHwl1OGJgv7IY3cgDKwQXF3aILaap058FgmTqyWBWk=
X-Received: by 2002:a05:600c:1391:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bc0ed1c269mr33035055e9.10.1796803096997;
        Tue, 08 Dec 2026 23:58:16 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc11d8ffd9sm16189645e9.3.2026.12.08.23.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:58:16 -0800 (PST)
Date: Wed, 9 Dec 2026 08:58:14 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Vineeth Vijayan <vneethv@linux.ibm.com>
Cc: Peter Oberparleiter <oberpar@linux.ibm.com>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, linux-s390@vger.kernel.org
Subject: Re: [PATCH] s390/cio: Don't include <linux/mod_devicetable.h>
Message-ID: <axkJfg7B8SsS9WtA@monoceros>
References: <20261207164307.976653-2-u.kleine-koenig@baylibre.com>
 <59fe0997-b9e9-4afd-9b85-3e26eb4c824c@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="a76uv33uuiytn3py"
Content-Disposition: inline
In-Reply-To: <59fe0997-b9e9-4afd-9b85-3e26eb4c824c@linux.ibm.com>


--a76uv33uuiytn3py
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] s390/cio: Don't include <linux/mod_devicetable.h>
MIME-Version: 1.0

Hello Vineeth,

On Tue, Dec 08, 2026 at 06:34:07PM +0100, Vineeth Vijayan wrote:
> On 12/7/26 5:43 PM, Uwe Kleine-K=F6nig wrote:
> > The consumers of drivers/s390/cio/cio.h only use two different
> > *_device_id structs:
> >=20
> > 	$ git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|a=
uxiliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_devi=
ce_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl=
_mc_device_id|hda_device_id|hid_device_id|
> > hv_vmbus_device_id|i2c_device_id|i3c_device_id|ieee1394_device_id|
> > input_device_id|ipack_device_id|isapnp_device_id|ishtp_device_id|
> > mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device_id|
> > mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id| pci_ep=
f_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_d=
evice_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_=
device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_serv=
ice_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vc=
hiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)=
_id|zorro_device_id|cpu_feature)\>"
> > $(git grep -l cio\\.h drivers/s390/cio) drivers/s390/cio/cio.h | sort -u
> > 	drivers/s390/cio/chsc_sch.c:css_device_id
> > 	drivers/s390/cio/css.c:css_device_id
> > 	drivers/s390/cio/css.h:css_device_id
> > 	drivers/s390/cio/device.c:ccw_device_id
> > 	drivers/s390/cio/device.c:css_device_id
> > 	drivers/s390/cio/eadm_sch.c:css_device_id
> >=20
> > drivers/s390/cio/device.c includes <asm/ccwdev.h> which provdies
>=20
> Nit:
>=20
> s/provdies/provides/

Oh right. I fixed that in my tree, so if it comes to a v2 this will be
addressed. But if the patch is picked up from this thread and the typo
fixed up while doing that, I won't object either. :-)

Thanks
Uwe

--a76uv33uuiytn3py
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZChQACgkQj4D7WH0S
/k7L6gf/V3uqI+ZJyuyfjagJP1kO9XjM5df47n65+C7goq/GW5wzMID0th/fYxt2
i8bNfCbbWZ85r6Eys5WBocsu9RkcrV2iATG7bCKsxJ2cvt4/insng68u7Mwansn7
5vIAqZyLcGiLk1viyijBq2C4rc7vJfEXCzKMu15olvrl/T4fuOGzPbm0/nlTWmJa
ZfpiaS0secnMJ/w/A8G9veb5RxTWxjdwwZS5/T9Ymf/cQyYOyLHMuvaPYXeHV7rD
xcnPiEx8RfnRIQEStZeaDUja84VUOfUcxnbA0ZjT0AcShybBsV5jIu7QUXOWDy2V
UAC1GC4ryWg4IIZstXxWpFX0ppnOrA==
=Maqy
-----END PGP SIGNATURE-----

--a76uv33uuiytn3py--
