Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265679;
	b=hiBg6so20uPcVSHZ2ua+/XoWUwfhzEIyQJv9eyIZyX9Eh7GtN0ukzUqZYBSRoubRFYoA
	 c+3SVeGrUSGFl9b/3efhfSckTXqc9nT+PzON3EmhO4zpiOsVqUr5pEekePpOE3l7pa41L
	 KCw57pdOUwePVCLks6UuBDLC/gMsJtlteXrVybcJeuTGMUkZzjNyikI5ThIV0IwUFtIPp
	 /FSfdOJt3HMdGEvPUfHF5FW+0yLkbXMotqPRt8w36RDR/d6+mbycpv2mKqPVPQ0vzOb17
	 vmPz49s2MvFEWQDa4gBQDCes1xULEF4om32cFDnyIBUtSUcKtEKRBLdPipOqOfaR2xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
	b=ZKgcsYgBrZ5SgAt9cv/ohH4lIpe6+I91hUBSpgey24vEzR1oP/PJZKn1Jt/Zp+0WsjaW
	 pmrNqxGyXKjpKPxmjUiO3vizDzjZNfEnFJC8+YGqhAeqo2m73ZCAaaKG/z//CiNUyR1hc
	 xc4txEqpBuz0m30sGZ+8HxTkcBC7FtpqFNkgA1/spqRf5bObjTnhdq+5l14Tlh1VKJZ3y
	 yW80UPCeYpMdhVfEZJE6skJJLl5N5uRNWtTAjho4BG/7ApgUoL2J/D8QjPFqY+2YRqkKE
	 MNj9qCB+FeJqQI6E5k6Bcm7jA/SOdEfuMzoyXsiKISk521Ai7fNu25RNgMmT4aEkWww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CheIBSiY;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9128606A322
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 02:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9128606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CheIBSiY
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386c71feeeaso11826630eec.0
        for <linux-s390@vger.kernel.org>; Wed, 02 Dec 2026 18:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796265678; x=1796870478; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=CheIBSiYEzGHXgAklL1J2Lh1hd9EwOZ3lKXDO7xlBVfQu3r4e79EzTkPAfLc1Jywpx
         wPQKbsd1l3bY6l9OMxNdq+Pcqzya5155KYmeuhqxYkcE7/hx+QsgO+vu67vEJ6xH/2ET
         imjdxp/ZPktaXMwp6j2bd6CBYLKE3hTG4IWQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265678; x=1796870478;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=lmhBLGMPN7KvADfrvUe84KCWSSpv1MrO8TwUCeoxJQ7siAP4jIUO4Ozurk89YL78Kn
         aO2RLqNLA4wE6SoNusMopo6lK+z8o8apbqWZyLGjZz5Nju2MgR7LLZMj/fsh0hNLcrBl
         bzimLHuUerjGj9UNhPVjk09HMEWpc1C4l9NulbuzRVO5u5zS/c0fXL7WgjZaQN6yiziN
         9BK2xff2Ob8phRE5TypDrBHcNF544GMt3UL2k/NPdAQH1mcQaDzGUzpnNrGtlgUrHj0C
         zcrA86KX+SE57cGemKiKL59uFzunDlxaJcmSbl8qyCFo9FxIQJHDtMW+RzVZRzwEkUGB
         YgnA==
X-Forwarded-Encrypted: i=1; AL+hErEdomKAJ5VWmHJzbxuIfe2m/w6QzSrFXt0rl5qSmb0qVr/SVI4yOhN0G7NzvdLsXC8N+OYmZ49GpEiq@vger.kernel.org
X-Gm-Message-State: APuU4Z+Wnz5an92kJ7VfdWlGBslvQwTon+2pyS24Nh2ZNT1ZNu7g+kt2
	nXb+lqfQ1aZiHHlq/SbDO1nIZRLJFhB7oXtc0KIYNxFQ1fhPrE4K3rgMjS5c6twj4Q==
X-Gm-Gg: AZFdTZfPW5F8hsmai0YiE/nP3z5Z4Pu7mxaVVPizLLEVyUU+cSxHc/YaNyYCfFzU203
	NZgIpR57jjYJRVcHR/tl7CKo2MOWUoswrHLVksPzMuMh+HyVNvPFXQLajoH0Oof9VcQbRfSmDkM
	3XU4spPOgSl58dNdd8LnZTJiTXSAhTVtZ0zeRGmEH5bIJOC2PrlVVAOLrqLFiV4JJwnffQi1PTJ
	SkUoB4MM9qXagCiWnRZCSSHaEUVBvZKcapdLpsKik52PjL2uyhGJe7YP4tKpGvSGySJ/htPEJIe
	FMI2hpvQePt8EFhw4RbH1oFXeoA4uwLA5iAtALMqSBgqpFrlhNEkV8RGoMwUqKr1wqn/UkUo2X8
	QJ5/QDJMEE9kC433rLEKL4obknDWlfpBCvR5L1JfXi4SUX52BQcMJL3AveZ4+NQzVjdyuzpI6Xh
	qrNDCaXZ5z42GlgLJijU9HPzOgNw9nCHcO93MDEjbCl3pc07dCUD8hlpotrAU+O864JKfw9nFnB
	vTbCKC9Mjv+dClAuBzOx3RxKSqtjzh5/1j7OV1gYCOBRyN78JPAw4vv5qa0YQWvTQ6ySkAvwk8Q
	TrhZ1MFuHwlZ30vsMTZZAFDLUFlufNjrQjceGgxKpe9OWzcNkCBLlTbp0Wj1GXWjmmEN7eMN72t
	ud45DdanZf6EJsw==
X-Received: by 2002:a05:693c:65c5:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-386b5ce496bmr29584568eec.30.1796265677994;
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm89953363eec.9.2026.12.02.18.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Date: Thu, 3 Dec 2026 11:41:08 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 04/18] zram: lz4/lz4hc: size the streams by the
 library's constants
Message-ID: <axDWqh9eKrEwPl26@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173352eucas1p2d976742de8a458d459de6650e3771c89@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
> <linux/lz4.h> gives the size of a compression stream as
> LZ4_MEM_COMPRESS and LZ4HC_MEM_COMPRESS, and lz4_create() and
> lz4hc_create() allocate by them. The dictionary streams and the per-page
> memcpy() use sizeof() instead, and BUILD_BUG_ON()s tie the two together.
> 
> Use the constants throughout. The vendored library that replaces the
> fork later in this series declares LZ4_stream_t and LZ4_streamHC_t as
> incomplete types, as upstream does, so sizeof() stops compiling; the
> library asserts the constants against upstream's layout at build time
> instead.
> 
> lz4hc allocates its streams by lz4hc_mem_compress(params->level): with
> the vendored library, levels 10 and up need a workspace after the state.
> The per-page memcpy() keeps copying LZ4HC_MEM_COMPRESS bytes, the state
> alone, since the workspace holds nothing between calls.
> 
> Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
