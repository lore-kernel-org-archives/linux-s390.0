Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914188;
	b=vD+pJ/1LLGaPmWwOIomRiAkN7mChz9KkVWxBLql36ZqUpFHKUasdfl6fFFOrS09S60zX
	 9z5Xpv0ovhaBxdoE8UGgydzGps/R4G9DwFRxHMgLZYjsSpwu0P4cPht5hypyB28J1Z/fS
	 wuV8YZEXGMg9595LUrf6X5DqbfiGLoiBxpEYUJSeDfXEZfGkp5p7p12CAXi5qMkPu667f
	 LbdLIyTn/0/YWdXSUb99IERalIFt/jWLQ6A0YUNdXxltd/O4ssmbh1w60EDrJQOnO5oMD
	 WdE/AKWSNYA4aQqoetJlqletd75B15VLTXFJeTWqSGGlc1lWJP1jEpMdS8/1OcZNtFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914188;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rMCuVWnqp1faxU+NXuSUce5Ht9yJ5oKoexedXQvI0Os=;
	b=VQJ28cyHLoRISES1KRc/PqNUeml7we1Tc+XjvhsK/DMytOFE1FaIhbUUbR7XXhG63CwF
	 AP3yO0c8NgFHNhdP57xyO4xXgROkdfEV6t2LRVHrJV0KwG73MQ0EBWL/NOQihWktkzerx
	 B0fADNUBPbQxY1aa1gviinXCfsV15kJJJu6KM4xrfEP3gmWROenKq4o+w2w9JDP1Dz0CT
	 W05x2NKMwPNQXU2zrQZy81ixvwfh+Rn636lRrbE9/4PibZLR0djXkwtGY3OppQyF7pEJh
	 aJrDFpLzWy8ytfuZCP2zC+Wmfi6IcNns6pc6A2WBOzYoFYO/jQ0P2NmAPFz+JlJFSGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jOtjPA/b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBF3606A32D;
	Thu, 10 Dec 2026 14:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOtjPA/b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6ADB1F00A04;
	Thu, 10 Dec 2026 14:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914188;
	bh=rMCuVWnqp1faxU+NXuSUce5Ht9yJ5oKoexedXQvI0Os=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jOtjPA/b2ceXAb+yfVdK/vNgPleZV81nvbHGnu4OUOHmsJXRjLaAHBBmQvGSa5mFF
	 Kd2ENtV2SNR8VsJSBKqOt5wAjMR21WwcvE77Px/q1N4E7/LprSa10hGCzHyS1sQCY0
	 +h55OvS1otNZmYEmcaAKsvagPfvsR0w9/7sS/HGz2O8QgQO6VbM1cTkzEu/l2alGTD
	 zEqTGSlcOu7KPhHtYwEKmZ6vvwLJbKybNW09GkqwSdHfT3tmFiRYy/dkgsvBccbOX6
	 zaHsHmHsz12dnGFOD+5gH/9mwEbLE44vRBbO0brSe5P0p8qHsqfTwSnfAiIcRYF1ZU
	 vf8pp7WnIXOCw==
Message-ID: <sashiko-outbox-261351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] dt-bindings: firmware: ibm,arm64-accel: add yaml
 documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sven Schnelle" <svens@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210144240.351272-3-svens@linux.ibm.com>
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-3-svens@linux.ibm.com>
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
Date: Thu, 10 Dec 2026 14:49:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] MAINTAINERS: broken F: entry references nonexistent
  ibm,arm64-accel.yaml
- [Low] dt-bindings: commit message uses ibm,arm64-accel not
  ibm,platform-accel
- [Low] MAINTAINERS: S390 ARM GUEST ACCELERATION DRIVER out of
  alphabetical order
--

commit eee10f5c3ac2aac23a58d653efe44f71615f36e1
Author: Sven Schnelle <svens@linux.ibm.com>

dt-bindings: firmware: ibm,arm64-accel: add yaml documentation

This commit adds the Device Tree binding schema for the s390 ARM guest
platform acceleration memory region and registers it in MAINTAINERS.

> dt-bindings: firmware: ibm,arm64-accel: add yaml documentation
>
> ARM guests on s390 provide a memory region which can be used to
> perform cryptographic/compression acceleration. Add the yaml file
> describing ibm,arm64-accel. Also add the file to MAINTAINERS.

[Severity: Low]
Should the commit subject and body refer to ibm,platform-accel instead
of ibm,arm64-accel?  The added schema is ibm,platform-accel.yaml and
defines ibm,platform-accel-v1.0-cpacf and
ibm,platform-accel-v1.0-dfltcc.

[ ... ]

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 29bb1c9a5eb1f..6aff15c96b08d 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -24910,6 +24910,12 @@ L:	linux-s390@vger.kernel.org
>  S:	Supported
>  F:	drivers/s390/scsi/zfcp_*
> =20
> +S390 ARM GUEST ACCELERATION DRIVER

[Severity: Low]
Is this entry out of alphabetical order?  MAINTAINERS requires entries
to be sorted alphabetically, so this section belongs between
S390 ARCHITECTURE and S390 COMMON I/O LAYER rather than after
S390 ZFCP DRIVER.

> +M:	Sven Schnelle <svens@linux.ibm.com>
> +L:	linux-s390@vger.kernel.org
> +S:	Supported
> +F:	Documentation/devicetree/bindings/firmware/ibm,arm64-accel.yaml

[Severity: Low]
Does this F: entry reference the wrong filename?  This patch adds
Documentation/devicetree/bindings/firmware/ibm,platform-accel.yaml,
so scripts/get_maintainer.pl will not match the new binding and
--self-test=3Dpatterns will report a dangling pattern.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210144240.3512=
72-1-svens@linux.ibm.com?part=3D2
