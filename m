Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264817;
	b=Ojbnp9jkyJnafrDCo86h25sXaHj6mqcBUfCt2PIzvvhgemlG1XyLpX9NobCqZrdFKlze
	 4V6nn/I1OIjDTXRGEvkXMsAZsfgU8h/q9NTOZL9E3W6kAz0ceea1C6GxlWbkhGKmqw1T5
	 yLXkKOJfYPWVCpqoJoxRdtW+TeQjsKZGdAmkQ3flpb2TLJN8ZToDlxYsqMoxMPAsJpULc
	 JHyK9LDBRweU6ewubUsJ/Ky+pmVFcNvdnwcOowis8tJcVTl1Ta7XfsgFG8lIJJwNgVMIS
	 jOogfIeDJNica5OMqm6Yy97TX39bBGkpqF9plwTkMc6fSpEKaRHurq8MPYrqVtHC58w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
	b=vVePNVRZ+acsZgrkPH/AclmueW9dRZvRM7WoFMdqFFQQ0GIz9I7vvRYNSOTpbU05fumw
	 UoNlPD7mImGq8gJIyW63OIM09eVy/h5FpQB1SJdp7CgpF0tAI0pr5fbR4ALL3Z/7b+4JC
	 b2R6eDlf4DqNYBfztrwj4NWG8yZ9DBqMpDRrEhCC7oTl22OsoQSXQFS72um8Y3+C5y+RW
	 2euo8F1nuzz1BuEjrVYX9TRur41K5RWOWNJLOBOBDfCF5jth+LUle52tIaaqsqCF5oXL6
	 G55wpbhItbNJEdKLCcxBkwH7biKUQA3Y5dS4ZI7fMq6kUo1G5BKfF/CNCZHqSlBcOJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18711606A32F
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 02:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18711606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a05b210703so6542161b3a.0
        for <linux-s390@vger.kernel.org>; Wed, 02 Dec 2026 18:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796264816; x=1796869616; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=WIlzO4tHKIUWC4bUQ3VSLTRzOy2sWBDPupyMKY/n+y4wuPoRs89MMbGqpSbP50BRSA
         DtSWLR8s3CGaKxSjRN4XoUg70o9sOnjiGqkayrUiEHfATPWjNFgaKjp+UifpQoeGkp93
         gDXL/6EE2K9VYbzKyTRoKLvgLNWL5i9vf3I2k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264816; x=1796869616;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=Q5rUv6lW3ed7jpCHgSnUYqBDucKf5JKXNg/tob3V1+I046JsGGVb7q3p7XOggTNmGe
         ODS/jytVXA8cwLuvdzKL6h8JIQu6+OIu4VVpffPDm0J64jz9sh1bJ8bwo1mzB2vNYRKu
         nXR57ct0e3BTCdg2huJmLZN8X04X5k2C/dAEWkNjK4AlgdaG95CSSbdNaQWS9LGzIxbt
         hHYZOpuoMxip9AzrQpVKe731KGGTL6N0ZApzYgqqlBWKlJWdSSgjZx481b6g/7PDARCa
         eCcc9e5aimxzQmU1N+ZS9z2NpT5U+j2XcR94cTJl4ud+poGx6EFLTq1TotytVpA03pcd
         yGpg==
X-Forwarded-Encrypted: i=1; AL+hErGAN5ul2MxYxL2c5eId9aoaDGChW8Ts3DqolpcyO+ywD49jSp5hZmzQP8oMSC2b2yW28H5GS6LPhcIm@vger.kernel.org
X-Gm-Message-State: APuU4Z/+iHdbZsdC5+sJBZtODADZsV1Id0+YS+HDGVNmCgUNzgiJ24Zp
	Yu+WwwMg3Ffe4peszJXwmHTc9dTAA3HxB4iAjyDRouHckbbphNjMSky0ZNPDO0GSuA==
X-Gm-Gg: AZFdTZca9nI3GdnfYqPgPo2wUjqeAdkkOpw+GwU0YCsUTj0cj6BYb2Lwln4ouw6G+bJ
	Ok4X6M2vPo862QaezJNxbnx32aOKlVP1HY679K7AyFrcHa8rPj4JYqvNb+oCq+2EPSm8oTz+//f
	6OpXNTu88ZfwWgunTD0ILBcoy2GdSVI8VlLsVPC/chgRcBzaZOvECSwfb9r6S9ZHX0ilvCjDiMB
	itkSxnAhM4fXKrUtEyg1MNK6UBw4xcOtYz/QhcfP1u/253KuERAuOi9uF6wll6KAyzJafdG+vwq
	0rz+rxL+NjFCsbZLYY+a7X1+zb5EyhJJSTo4Tp4HMZCsYg601MDJKz1Y1NndYVQjD9d9z92sTeD
	pkz1rJUx4qOJUd6ymybeqca9Llv9wLmZkkadvvAi/hIECHugbO08Nak8RPe6r7nHZYJRzfZ2WX0
	K9n8dlKzzIUUy7fWYHi1jnWsBsda7T+SUlDNysrH9uTMD9nDIEqwyXNkoSJD4NJR/2tHhDDxuGz
	45ZOa6ATjWeC8uh+IfHOJQYpqluv6Yo/Iioxek52h4+Bnjmh66xAoa70cxG5N51Bq7ZQzehOebM
	cw7sgE7DBhNyQmHmQOmhYmtJdozcGdyORgcWvWNqEPhQw0xaSYy57JnjGlO7mlM7jkzMUg==
X-Received: by 2002:a05:6a00:1ca7:b0:880:4b56:dc28 with SMTP id d2e1a72fcca58-8c87b9cfac2mr43595284b3a.15.1796264816319;
        Wed, 02 Dec 2026 18:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm19327408b3a.16.2026.12.02.18.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:26:55 -0800 (PST)
Date: Thu, 3 Dec 2026 11:26:46 +0900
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
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axDTLreo7yRoRPrp@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
[..]
> +++ b/drivers/block/zram/backend_lz4hc.c
> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>  		 */
>  		pr_err("invalid compression level %d\n", params->level);
>  		return -EINVAL;
> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
> +		/*
> +		 * These levels select LZ4's optimal parser, which on a page
> +		 * compresses 2-5 times slower than level 9 for well under
> +		 * 1% smaller output.  It suits data compressed once and
> +		 * read many times, not swap.
> +		 */
> +		pr_info("level %d compresses as level %d\n", params->level,
> +			LZ4HC_OPT_MIN_CLEVEL - 1);
> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>  	}

My preference would be to just return an error.  We should not correct
"bad" user input.
