Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032183;
	b=HZ+tO1FkHo6ZMgpW0Js1IfXmLxsxB+O0jA683XI1YLrbe6kecUHewVIp3e1f3I8bueUh
	 3gdW4KMcd6Gl09x6uSe4ndpUDBw8gJxiEzBAukJN1cRJqNLNDqueDZCoSuxIr5bE5tbLk
	 FMP7vdztA9NkZQVbQ+AlEeQRChF/SbXW/5V1Ucx4vwHHNGci0Tao/TLD3Y+g/aWqsF9t+
	 GX7pM+4SNYI0oWEdfpZK3l6ijzIJs4cn+zlOaPSa1wOFyF4j2RS3vPT3nsf8Y77Vc7OJu
	 OWZtFW5iln1Pc6HE1j4nipA1MMx2snk1siJK6PCsxjOT5fmrPUDVRZA8HBmiZkCJohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032183;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=OlwJyUVXg8+canGSu1k9dL2l9qo/5oejJ9Bdtj4RgtM=;
	b=I8kUE2pgueKzpCO7ZTb+qfxeO3ntpeYu0GUPWQbNbXjlBRVsnYkSts0VpALgjYivE0E0
	 ZNnUELMKJkyBM58B3hmwdvRYWEtKcdV/w1zH5+jmbt7TVr6FBzAc/pc+/cDKRMTCvUZku
	 ddc99tY4Ot5Q9exwc+K+ulKjb7IhTOUDDO3w60sA/WeIKGsJCJHTpK5+USCJ5ZdU8+xas
	 EwnKgxo+H8qZNkRsULAOewr+26m0U+zhgdj/JiFX2ICLu9uUpUPT+CLqxMMVu47ojpz0k
	 TlTfrlnzAGg7KHDpbp5IvLVl/mA4QTcDvoZLUvyINaTnIuEZwFKZMD+HQBzFP9Ir89g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F89A606A31F
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 13:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F89A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9a369d4d61dso1229859241.0
        for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 05:23:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032182; x=1798636982;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OlwJyUVXg8+canGSu1k9dL2l9qo/5oejJ9Bdtj4RgtM=;
        b=xOMVlYhC5jW34SAFRGV+5cSphye+I/BKNs4wQ336QPtMjiMQzICowDKCyUHRRlijOW
         IwEFuXJSVKNCga72imO/gdPS3CBeEwPkrxYCXFYhZEH7ZRThfXCUX7YHg3NQaWT68l2m
         CNLTWgZUl/GdzbAsVuUWGE7jb5uQqApWQLrIV9AVprWmw3J65DnFR1L202+yRb/N0gEA
         3V4ZtLDEiMh0Aki3RJFMZVeIP/PEVfWPLrBOQJSmJdSkFQy8gL2kncuoT11EFTn3Htb2
         VvFXCCJ4ger8aMjxfh789JrWrhr4XWnKjwAhdh+QYBRGXTIbXCkZqcYtxMQu+Q75hPjw
         R/rA==
X-Forwarded-Encrypted: i=1; AL+hErHbzLhumV9hz9ANy7opWOIkfU/5U2a3JaDaAqO6X3ZtMR7oqixA+R3Ki4oZvTwUxYOq8UEac56wN0ZP@vger.kernel.org
X-Gm-Message-State: AB4q+uGQV4iCknqBJe1uZpMLVlLJH4dbmHqPV0X9/1klDFH7Wa5icX/J
	tnnM+f5ywN6cv44+hQVj/Qql+NegK+gji0VvDUOFAsoxc/1OXNBtSBawxRnK7Xjk
X-Gm-Gg: AZFdTZe3GWFM0aCLkRA/YDctuYszzjUwOFw2zzMsMumkiPnVup4gNSMoMLCzKNqXTBc
	Jtxjy6/a00n6bVSF2nRUoxElO53bItdDqrl7DEJOu5mkxjpeVECWwMhPrh3NAGvOvHZ3pVHh2T/
	PtYIuzWWp3qi6O1eLGGhTxIsK//lVojIFp68hoIi5TmVreALtZgujf2zUGIUkpOKcM+JrnCT7VG
	BDFgbrNWMI1s4XsyzBK6/AMU9VHeu0LJuUU9FNhRoqRmUoyLhvAy0ehNPMx/emEjJv89gpHswyP
	RP8g7ZM5uM6qZbobN6j6aiQPGGilgcSvyWQnGXmwsQ7IaS7Ig8JgrULAT6v0d7mycAvPLJbrP+M
	6nNOjlds38jBJ8AAhvITGKm6mnxO0PPf5IGThQfg5i4k2+k2EkoEz8Qj0meHUao3uy81LRRKcv/
	W+RY8Z6V365IA1WGm6gX+0nJsifm13yZcxdl2xK2RPMPCyZX96BxvDp1h1v+hHLVO8GTLi/tURd
	CEPdvVP1wI+vbgMB8au7Fz7Gp+ZM7WTx/z32En5bE9CH/a12ePstZA9btJH5NZv7XENmcn6ppGK
	w8KgDQ4ljKphjIFIFGBKYDA0MgIonhQko9OJ6JdmwW+NOL0DZ4DJ+z6kYXWNztiZxZgiI+OnQX2
	O1gB/pcNsYMab
X-Received: by 2002:a05:6102:cca:b0:7db:110f:d257 with SMTP id ada2fe7eead31-7ddbc09b268mr1635720137.12.1798032182011;
        Wed, 23 Dec 2026 05:23:02 -0800 (PST)
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com. [209.85.217.46])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a35924796csm3524243241.7.2026.12.23.05.23.01
        for <linux-s390@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:23:01 -0800 (PST)
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-78fb1fb9508so1599557137.1
        for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 05:23:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFAnxi+BinPN0S0YrqlyzmtfVVeTt0n3sxbIJL4gfrcgTFcTc0JXt2RnVDaHppJBfPG/HIDi9bQ3i6/@vger.kernel.org
X-Received: by 2002:a05:6102:2914:b0:7b1:3ecd:3d8d with SMTP id
 ada2fe7eead31-7ddbc09a726mr1553632137.7.1798032181136; Wed, 23 Dec 2026
 05:23:01 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260818231646.804507-1-wfelipe@google.com> <20260818231646.804507-2-wfelipe@google.com>
In-Reply-To: <20260818231646.804507-2-wfelipe@google.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 23 Dec 2026 14:22:50 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
X-Gm-Features: Aa3M54qW2PKIq8X1gOX_bMMwu8uH8L3GvzEJLg8Kf0z8UDOK2nk44wanzzIIVJE
Message-ID: <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] init, arch: make CONFIG_COMMAND_LINE_SIZE globally configurable
To: Wilson Felipe Pereira <wfelipe@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	=?UTF-8?Q?Maciej_=C5=BBenczykowski?= <maze@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, linux-arch@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Wilson,

On Wed, 19 Aug 2026 at 01:17, Wilson Felipe Pereira <wfelipe@google.com> wrote:
> Currently, s390 has the ability to configure the maximum kernel command
> line size via Kconfig (CONFIG_COMMAND_LINE_SIZE). Other architectures
> define a hardcoded COMMAND_LINE_SIZE macro in their setup.h headers.
>
> In some use cases, such as netboot kernels, rootfs configurations, or
> larger initramfs setups, a larger command line size is required. While
> for embedded workloads, it can be reduced to save memory.
>
> Move CONFIG_COMMAND_LINE_SIZE out of arch/s390/Kconfig and into
> init/Kconfig under General setup, and update every architecture's setup.h
> header to define COMMAND_LINE_SIZE as CONFIG_COMMAND_LINE_SIZE.

Thanks for your patch, which is now commit 1187dd34054e6815 ("init,
arch: make CONFIG_COMMAND_LINE_SIZE globally configurable")
upstream.

> For user-space API (uapi) headers, wrap the definition in an
> `#ifdef __KERNEL__` guard and retain the historical hardcoded default in
> the `#else` block. When user-space headers are installed via
> `make headers_install`, unifdef strips out the kernel section, ensuring
> the same value as before for user-space applications including
> `<asm/setup.h>`.

Just wondering[1], what happened to "[PATCH v5 00/26] Remove
COMMAND_LINE_SIZE from uapi"[2]?  It seems all parties involved in
that series were CCed here, too, but no one spoke up?

Thanks!

[1] I still have an earlier version of [2] in my local tree, so I saw conflicts
[2] https://lore.kernel.org/20230306100508.1171812-1-alexghiti@rivosinc.com/

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
