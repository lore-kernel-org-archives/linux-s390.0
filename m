Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575627;
	b=Ub5KzO+VRx9r7kUkOGb1ZzxYGZ4KCq3OrnTX6fgSaT0SfpE4X184Xi8uu9C88cXGje4r
	 9fjIunaqVnP8GWiJc+KkNDZtpig8X3bKz+idUSFegX5VeghzQk12m65LzSExZApjb5p9N
	 KRXuUEAKPT3YNc/FJeKYFZzXZy/TR3B6ELlMstxf9cznBsr77uuWtHhqPExcd7DYjlpCw
	 0PjBJnpwMmx1CEtRaz2iSE1JhPGlqnMdl/wJiHGJvx3VthoL+W0Sd+jkmD4t6sKQD8Duj
	 ELPKXwN+8HQNkwLoHixJsW4vVZMeuMS0Pjj9foP9F2lFJ/N+D2MRkX4VErhoLif2I8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575627;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J+Qj451c9MFjg0O0O7HiuznxkqXnhjcI0/ofxmvniZs=;
	b=XodoaJ9J46fUeE58KavMR/mWXzW/AWlNTwHpEUY3b23Qg4rEZvmr8LTcvfd/yUMVIwaQ
	 wGMG0uMd8w2H6Gvenlcb6aULyexFJ4m3n19Us3wA6W85xc7iDOSr9iKl45boiIyrOATGD
	 YFlzQkNBS+6eLoJrUh2h4ajMVELnssmuzsfr7aJF9N086xek+IVOmGSr13wdPNhjBg46C
	 ipzbPjg9WO8Ju/cDXQNqqC+pMhN9fzqQlYhDoRKfUQl0OGIKlGQ21ADHpg0JmFyWuow58
	 cEQBDuKMdgKipNXxV1Qs2CDfrdoHn79b3FINMLanu9YD6FhugE+iMCWS0gxWeZi9A4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf8sZr4z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C262606A331;
	Fri, 18 Dec 2026 06:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf8sZr4z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F8511F000D9;
	Fri, 18 Dec 2026 06:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575626;
	bh=J+Qj451c9MFjg0O0O7HiuznxkqXnhjcI0/ofxmvniZs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jf8sZr4zoOBOj0z8uviVOldjq633X8cJkBytq0kgtvtkuBR+euXyZm2oe6yotfujT
	 3CR00m4BPxXYlo5fqtmoVoG8Cvymp2Gm44525aEolG0rX8H1nSJCeSx2NPc6dH+kFn
	 UU8D1rxm9CBv0w0OUL8i9gF7V9e97zbhGapXaZ4p0nAedmE9Z0uB4rmZNjlZfAD/GP
	 fNh8ew5FeD0m/EUoBCkJWIwx5nr4a8QGn1EJ4aotzT3gIErF8C9FahMriIOYFpgbFz
	 u7tptQNE+0FtQX+CRQrv5qXNhlYSvrzlGyWc/W5qRDzxWlzwHFZL/I50wD2PjFRLlg
	 fxjpdQuWy3GxA==
Date: Fri, 18 Dec 2026 07:33:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Sven Schnelle <svens@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Hendrik Brueckner <brueckner@linux.ibm.com>, 
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 2/3] dt-bindings: firmware: ibm,sfa: add yaml
 documentation
Message-ID: <20261218-sweet-intrepid-millipede-fcc8ad@quoll>
References: <20261214204250.1165227-1-svens@linux.ibm.com>
 <20261214204250.1165227-3-svens@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214204250.1165227-3-svens@linux.ibm.com>

On Mon, Dec 14, 2026 at 09:42:45PM +0100, Sven Schnelle wrote:
> ARM guests on s390 provide a memory region which can be used to
> perform cryptographic/compression acceleration. Add the yaml file
> describing ibm,sfa. Also add the file to MAINTAINERS.
> 

A nit, subject: drop second/last, redundant "YAML documentation". The
"dt-bindings" prefix is already stating that these are
bindings/YAML/docs.
See also:
https://elixir.bootlin.com/linux/v7.1-rc7/source/Documentation/devicetree/bindings/submitting-patches.rst#L23

> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
> ---
>  .../devicetree/bindings/firmware/ibm,sfa.yaml | 37 +++++++++++++++++++
>  MAINTAINERS                                   |  6 +++
>  2 files changed, 43 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
> 
> diff --git a/Documentation/devicetree/bindings/firmware/ibm,sfa.yaml b/Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
> new file mode 100644
> index 000000000000..9acb334496a8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
> @@ -0,0 +1,37 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/firmware/ibm,sfa.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: IBM Platform acceleration for ARM guests
> +
> +description:
> +  A memory region available on s390 in ARM guests used to perform hardware
> +  acceleration functions.

Memory region as reserved memory? Then location should be
reserved-memory dir.

> +
> +maintainers:
> +  - Sven Schnelle <svens@linux.ibm.com>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - ibm,sfa-v1.0-cpacf
> +      - ibm,sfa-v1.0-dfltcc
> +
> +  reg:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    accelerator@0 {
> +        compatible = "ibm,sfa-v1.0-cpacf";
> +        reg = <0x0 0x10000>;

Odd address at 0.

Best regards,
Krzysztof

