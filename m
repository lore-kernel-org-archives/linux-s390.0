Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464057;
	b=TIJf3GqEU8yFIJNJw692Xa/5XXh7+OXcPTxXgKzGoGgTsdLlocLhgtjo/Xa5JQPTl93Q
	 Ahc6TdpypqOscnFKEtWcoXdKk0crN7UlEGotEQf2XUuBipwvjnirwwdFybFSP0/2YTI5v
	 yDYV45kpLNLdCruzln71+WemGWxmGvWRXc5fBuwM1MKqwUA3iQUhLWWc1ay/PiLYb3dcg
	 fIZ7XGVp36ZtaelDGwS4a/PE0X+KugfQxYhNOGezohMQ/MpDxL3c88oP/P1Fartqcflim
	 k4tLAN63RHCcw9ZHv6yKChfr//s0tSDek8tBSnY1csiP43BBiB3WnuSCdZKNr1BhTRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A3iFNr9/gt8L88fZSCL6wBniiYy0/GAKI/h94oVW3fU=;
	b=Usxtj0xIWQffy+HZhI2XiIlLOVNkPEVopw4LpYEOjdHGbQ6NuhyUbdLZjxwSi6LJvBUV
	 otGG5Q3oUvVvEtgcM2i8O2bCB6ZQ/vTv2IWsCoM7RZM7xyrbg6vKzaLdJY67FKuw2BBGB
	 NwXg7F3R54cVQQ5/WNSzJgnJ27JnDS9zjCPAXjqfUVb5SWBZu6N5OQJuuOFKJe33HkyAW
	 sKPg1d2/OtlYJ7P4ktZN08a2h3OmEWOdej8UmCqVPLozg9Iv9pC1PIJ57X4U8PLrzJe4f
	 HSW2DCgFO2fgdKQk++ZA7VeydCaa/mrNIw0de+nTUazrG4nYPhcCN6bDWyYEEmJF0ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QhVBJLxR;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42303606A332
	for <linux-s390@vger.kernel.org>; Sat,  5 Dec 2026 09:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42303606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QhVBJLxR
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso13677755e9.1
        for <linux-s390@vger.kernel.org>; Sat, 05 Dec 2026 01:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796464056; x=1797068856; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A3iFNr9/gt8L88fZSCL6wBniiYy0/GAKI/h94oVW3fU=;
        b=QhVBJLxRutf6Sc53QIq5ykh2HLhL1LlddVJrJu2+K5kg9EFwl9lPLZaDw4ASu31bNC
         +44m12M2oBCfdUN3sYpW7Xmg9dDkvgu2dQkLeMLqO5LP3eKJYuo/ENdUjfneAlB7HBk0
         udX4hitMGyQi2CUC6miul8PSXd8iAI9wq5RGTOqKg/DpB+LInETSqgEhw4A4TnqG8uV1
         3y+1n9C1cKxlhK2vw5idIdlkRuvvI7XdAz69eB+oPpHAFZR0DpnxhoCY/VTotPdth0sK
         na3Sqqe1UzYymNrUg2CnrtIy4AGOo3h1+E1OBkuh8BY7l1SJJECJfHj4QewyF0c9sVzz
         sM6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464056; x=1797068856;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3iFNr9/gt8L88fZSCL6wBniiYy0/GAKI/h94oVW3fU=;
        b=fiQxpzYQmQX2M4UbyuMMxSl8XN+i4bo8B1xAh4a2HLCVKE/d5SG7muz8Z/0aX1hgBC
         FPlqIMPXKiHm80TdhBfqyNYQW56z5bvXzxAY5nH+6KJutFum/POpT3p5Z06qbRHtnIQh
         iSHKuaeXayXUJ57jOxguYL5qrJIJDaRQGKE6lORIeozXiEFdQ/7CQPBDoiFVyaGwm8+7
         g7BhFGYxB7FhfgYvRyAEm6Qbkp9ceLMIsb1bpvJ/Z7e5R1ts1zYrUc1cfNNtnoEIVRC5
         TgQtoOTElFyqYDNCNyZgFyxEBitnBHK+TistP6SR2eTx4s+gAXHOBkJ1AlBDbq7peBA4
         ANUA==
X-Forwarded-Encrypted: i=1; AL+hErHDyC1sCPIyP6BYPj3Ws5YcpraPKbWQ4fGyKj7m6ZUOaz78IPaiSKkuJsCw+d1ltAHPB5FTz7dLmRJj@vger.kernel.org
X-Gm-Message-State: APuU4Z8DY/OmuUWnBIHWt8Ego/T8UlI8PG97be2A5oJqH/aYtxolBshn
	PdIWuPPfIP/FsBrolHil49jxQfzp0GzEzLW9AJsoejMN5MBmAYNtu7Sr5w8il1PBw7M=
X-Gm-Gg: AZFdTZe2Mj8AbGqgx6hJtkqV/AoPBGDHkMAOr7cjjEF71LwMR4NCpnZ/X666EcAAYsj
	JAeGRcSa65SjusKsPVTpYYgAKG3sLmE3MmbJGZ4R0YaK5ie7099StE/eDtDgaG1cW805REZ8Dee
	khPPzi1r5xa3tg3Z3s25Mmu9T/mjNIMwHvGezEXIH6GLHlTBSYdRtC+RzW+07jldz5VmazKNgC3
	ZA0fzl16tsgrpxtuaqe15ajK2lj8aItay9Le+A6FZ9ebMDqmdSj+ilI4QIN31ALm33lMX4bJPwC
	f8dgwbsuWr5CoVQ9De6M/HRgtC67B7PYkCmeNcjhbOFtrZHxeW3Ms/eqUy0oD30A68cgwQGu4fW
	KCF4ODk24y5PZLk21upOefpnT8onKBeYIg92eWSNWTB4zdG/9yME4C+nVaToFpAMBJQSFf9zSkN
	5YHxL/tsOy/LavFeZLmi+T/bcHbawx+HcM/yH0GadlkdPqZoeLht1gffZ+l2WKp2Uvl001x8koo
	NxCOa8pMedI8mef0LyRkt1PDmpfwUrUWytYMoLAIxrk+gzJGjoYBhQu8XAXk9JtnquGvc0KdW2F
	BraW4JGbhR8hzwUv+2TP3GLSexgPek9SkA==
X-Received: by 2002:a05:600c:1d05:b0:4bb:6823:3d3c with SMTP id 5b1f17b1804b1-4bbeb8d2315mr92040435e9.20.1796464055648;
        Sat, 05 Dec 2026 01:47:35 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00daf7fsm234548425e9.13.2026.12.05.01.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:47:34 -0800 (PST)
Date: Sat, 5 Dec 2026 10:47:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Sven Schnelle <svens@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Hendrik Brueckner <brueckner@linux.ibm.com>, 
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org
Subject: Re: [PATCH 3/3] drivers: firmware: add ARM on s390 accelerator driver
Message-ID: <axPcb4_Z6UJIBf2d@monoceros>
References: <20261204144529.960326-1-svens@linux.ibm.com>
 <20261204144529.960326-4-svens@linux.ibm.com>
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
	protocol="application/pgp-signature"; boundary="rr645amwjien2dq5"
Content-Disposition: inline
In-Reply-To: <20261204144529.960326-4-svens@linux.ibm.com>


--rr645amwjien2dq5
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/3] drivers: firmware: add ARM on s390 accelerator driver
MIME-Version: 1.0

Hello,

On Fri, Dec 04, 2026 at 03:45:29PM +0100, Sven Schnelle wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides acpi_device_id and
of_device_id, so please don't include <linux/mod_devicetable.h>. I want
to remove the latter and so appreciate every driver that doesn't
introduce a use. (And for your motivation: <linux/mod_devicetable.h>
pulls in several definitions that your driver doesn't need and thus
introduces useless build dependencies.)

> [...]
> +static const struct of_device_id platform_accel_of_match[] = {
> +	{ .compatible = "ibm,platform-accel-v1.0-cpacf", .data = &platform_accel_dev_cpacf },
> +	{ .compatible = "ibm,platform-accel-v1.0-dfltcc", .data = &platform_accel_dev_dfltcc },
> +	{},
> +};
> +MODULE_DEVICE_TABLE(of, platform_accel_of_match);
> +
> +#if IS_ENABLED(CONFIG_ACPI)

Is this still how things are done? I thought these tables are supposed
to be used unconditionally nowadays.

> +static const struct acpi_device_id platform_accel_acpi_match[] = {
> +	{ "IBM077A", (kernel_ulong_t)&platform_accel_dev_cpacf },
> +	{ "IBM077B", (kernel_ulong_t)&platform_accel_dev_dfltcc },
> +	{},

Please use named initializers and drop the trailing comma after the list
terminator. Also note that { } is more common than {}. (Also applies to
the of_device_id array above.)

> +};
> +MODULE_DEVICE_TABLE(acpi, platform_accel_acpi_match);
> +#endif
> +
> +static struct platform_driver platform_accel_driver = {
> +	.probe = platform_accel_probe,
> +	.remove = platform_accel_remove,
> +	.driver = {
> +		.name = "platform-accel",
> +		.of_match_table = platform_accel_of_match,
> +#if IS_ENABLED(CONFIG_ACPI)
> +		.acpi_match_table = ACPI_PTR(platform_accel_acpi_match),
> +#endif
> +	},
> +};
> +

That empty line is unusual.

> +module_platform_driver(platform_accel_driver);
> +
> +MODULE_AUTHOR("IBM Corporation");
> +MODULE_DESCRIPTION("IBM s390 ARM acceleration platform driver");
> +MODULE_LICENSE("GPL");

Best regards
Uwe

--rr645amwjien2dq5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsT3bIACgkQj4D7WH0S
/k77DQgAidO6W9UkrESMHAXz9GEbm/3CciN+xIkmLzO7eMJE2Cwf2ORuJ5W/BDpe
v8gL+5kmIvoKovgZot4NPZr6kI7QKxjxKejo/bbvNuhkWgEsVccO1OCASqbODmTj
c+sEwRIwT0XV3wP83vB6OYqDqXRZjtPj1AlrLwpGXy/mbmbSQ5Fde6FT6D4gt0Ay
GK9p5AOxnTia4mcaNvJXS/lIp0blyAsTvh59DmzX6/vAlFLonsj5f14k1yIvatgL
cO9A4p2GNhGvQXhsqy3YiFB3hZOkJp0uXQh31z+EIiWLG+jfIbX2ub1V4/mvBtYI
Nxh+yoNAPjJ+S8y9rmaxt/Eg6fACGw==
=7z5B
-----END PGP SIGNATURE-----

--rr645amwjien2dq5--
