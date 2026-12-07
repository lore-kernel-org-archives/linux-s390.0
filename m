Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606067;
	b=nLjxmoNxoGwN8rsL6z+ps18RvMkyQDfajluVq70NhcX/vBBZHz25+6qYj6M//DynnQ1L
	 OYtv2NsfNzENKi7qaRhe3MCp9Pb+80yC1BbegfYvgybAaQVrweEiksVwSR+YWw58aCo4f
	 BHzOQd3e+LDFOgBGPfnLwCMVOI6yyEFcdBjGDpXvlj2ejLq4vf+LjCxkf/dG9zLPRpQcY
	 WcUjX0SZPke+kBqi1mSueFbXJozjzTr5uNZPlr00joRDCftT9nGoOFtbt598m0mHjSZo2
	 QpORxvQz+xC5YL3htohPko3lWgfUPMxSB1dnjgrq1+e3NCSUo0f/xmDrdfveSnz2PUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
	b=xnffPXlAgdn9G8x/lHbgSx/f0nWTfp4jysvWZeI3XHs+ZO5FVQEhzg3jZURs2+1+kOR8
	 ipCYee5O5Y4CdIkRDz+6zV+hYKKMZFezjeALqeftvN+7JQv1CWEqWBfP5fEnFUHV1DWxe
	 dTHD8m1p0fwr8l/tf5NZkobpvl7ylqWMMRsjuwtAdNWpJ08zyRKWrxbng8OWxnRr+iShQ
	 zKNp25EKjflpJHiC8tAUNYQSkkn0iH3lF/FNlDsQqo9KgblXf39yLAmP0uZq/STW5ZsBf
	 HL6QZUn9XqGoolvVfYw3OT58eYCzg3SXRbwK+K8pniGGZwSWhPM42CGlSx43jBU+oyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="QuBUKe/e";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37258606A682
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 01:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37258606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QuBUKe/e
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3866a784546so3910764eec.0
        for <linux-s390@vger.kernel.org>; Sun, 06 Dec 2026 17:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796606066; x=1797210866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=QuBUKe/eXrTIEL472se0+2cMsTawVl7QwWVb55VUBPONvlJ7CX1HBYFsWQ+AIh3hf4
         J6z+qtK/e1WV/8ATkpE7GRAFyfrqMC24OtlLep5iqiXNKbrcHBCmrPc5E1ByOnwz4KG2
         9ylC7iThCOcN2157tzXGLtAQSnmvy/1oUUXXY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606066; x=1797210866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=ifff/cdUT5vInPsf9xe4zkxYrRaf7Pbcc6CbXJTuOZFVEEyoBoGi8uMwH7o+pzS6cZ
         /m6pNjKiu0NZcMVQel7LLgNTLHjCwpf/AQ8qAN98ogVt055olwoeSpDdwT7HqlsRUE+F
         qsQEMfCGOwXfhg0HXM7EQzYYTRZrnQxR1uuzdRk5ruIjIuk8C02+pfCgO+tOrxB46c/s
         DK1K0fVW/m6CIFU9H2C2Q8spNdkqv2O6SxZUzkMAwpJ/pp5idrGrWQCuvpvPelLlLNBq
         EkSso9OOGlCPErFxZtQgztwbHLjn6WyBhrBSc+85uOOwwQRAthQeGz8JsudduFO1A5li
         iztw==
X-Forwarded-Encrypted: i=1; AL+hErGv9/VQb9iRTChrqesChGs/Gx0DmgxxMcKx6Mx2j+KRI6ovGJHsaeAyf2vY4MnFprS3IAyxIVTDezaO@vger.kernel.org
X-Gm-Message-State: AB4q+uHLUWJgIxzyOkMk2lj/YWZdeGIBwZLmw5e1DLZ7CsTTg0s9szmQ
	ADShN5IiVvUgYAxmN2bHHKSTlGTzgdvZ4zVsW5ybP7uAHHgzG9/Ah5e6h8LjsS2z0Q==
X-Gm-Gg: AZFdTZcoYu4YkC42Od5MmN8SL50gpdzfg5w67EzJfqzxH+8tyasOjjAeVhv8q8lA7Kt
	wwyR2PU236yhNTdoZfPtkN6oybMCPP2bHAyzOC+fxBBr35s6vuq4I/7TC4nBj6XtTBscqpVC1ah
	GCkO4clW+nQ9xI7OY5hGNHK74ZlcnpJDwwiuplidIAIi5E5tzDOF/OmkLxUVysQFE3AEShX7yK+
	u3nnaE90+F5kBy2z3Grch3c7Qi6IiCUJVxv1cNpEjbge/5cPiMsNFufUy69p0WZZDNVIz/oqh9I
	Mr1QEEyqVtIE0kau9lN8fKJYpRSqGMk2wu+YLg/RAA7XxVLMLzBFuwOC/G2XW9d7EOF7obYaTjY
	d+aVFxIiy1EHtyQpX2VhrxMa4hBppe8DElTVx8/k2lNr7Xs/SCzGeToQ2fY/EvAUvSs0j3S8OFI
	yU+wWzJNoJAAY5MOgauM2w+XNkLfR5ivd427qbQfD68BCioANalJdIIiaiek7TZShkG8D4P2OqN
	S78PUkWiXMOE27nNJY2856X69/KJR3dsQBgjxakE3/mQidNzdboWApZRInS84esou1Uco+RBBHH
	4SceJQxfRgqUsMWcKoVtV6DTQw1CJW/vdsuWWDVFEpa5fVm3dqY0noIGolDScVXIEY1j4yZlsSX
	frJF0C4s998nNWg==
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id 5a478bee46e88-38752129223mr9035367eec.25.1796606066300;
        Sun, 06 Dec 2026 17:14:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm55257609eec.10.2026.12.06.17.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:14:25 -0800 (PST)
Date: Mon, 7 Dec 2026 10:14:16 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Magnus Lindholm <linmag7@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axYIOrW13VTnj8D3@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
 <axDTLreo7yRoRPrp@google.com>
 <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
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
In-Reply-To: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>

Hello Michal,

On (26/12/03 15:25), Michal Wilczynski wrote:
[..]
> Or I can drop the patch and pass the levels through unchanged.

Let's do that?
