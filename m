Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391853;
	b=fhDXqaVm2t/6jAIjClCnhBslcH067N3P20/8ISZt1UkozddKdHH6+9xlox8qhrARFqkL
	 6h3WkxZC2H2f/M6wxIAilcMXumZs8HIr9hv2J9Wzb2Sw6kfF/alac+d3mh7V359oxCuvO
	 bwY6AQ0zfnY6SZrJrH4k7HgIGQbbdk1pYHBaITOh8fQWSW94/4G0Mjs9SD3oonrXfA9Mk
	 ttbKndb6RbxM2tbVhw/ZJPoFogvrdFXzXEVBsbobICoVw1ZFyP0MpAlMD/NX49seXMHHE
	 U8Rbo2A14gvMJxwhNiNu0mye4oaCuyRdRKZG1KOHBJqvBLPqDs6AM7nyDfj5IXRS0sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391853;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=PtsLvGsdkzOOAcIn0f67e++ma6rw8YK2zMlZTVZdYlg=;
	b=MKOmRnrTRtZqYxChFcZMvlIx/zFCgHg0rAOWXzVULcvOLhx0bEM7wI1YXoV/n1eX+mxv
	 cpaifcDygTB9iGtq7zfB0ahYzOPnv0Driq7+I4/mU7YpLeK6hB0uDl0SM4KEXBUdvKNEu
	 gnR4rytCBMBvg7jqt7INgYfLhT947QLn4JJi/uj9Gdc61tmGqgM1EQthT8v0WOy44BUQu
	 1TqwuJ4t2WukSfP+VQF1D6I94JAQcN1ITlOqaQTkPzD0K1si2HGwIiGy8b9zwqpaBGrQ1
	 hPRWi52hMTQkOo8HOgbCV5z7h2U1AlZJEwrMxh0r22ALvTMSjF8gakaCQG0e9cg5HyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HTi9oZ1H;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hVCYbynl;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698BA606A334;
	Fri,  4 Dec 2026 13:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 698BA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HTi9oZ1H;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hVCYbynl
Date: Fri, 4 Dec 2026 14:44:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796391848;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PtsLvGsdkzOOAcIn0f67e++ma6rw8YK2zMlZTVZdYlg=;
	b=HTi9oZ1HsGvWtMd+8OgezOGOaUdGfaCTQBb2oYIwQx4TR2jkxKdO7f7GUrTTxtwKdbmCz4
	fn1CeovbT6v1nm5mjPXcUmOh6A9qRTw597QJsPMeMpVfZEOs3AjMVRw2LPwdSCOpmICYNX
	g/1KDG57mgkZydb7qGLWyVEW+Dv73e0/056YQ2RYERWwe3kONeWSGkRlvHc4dXMnDnnWLD
	qhsX9n22885eynD4a8KApkgzHdZ14HqM9/izXJ2GaMyZa/xEaGRw2o2Gj1hsuDZTWQW/aR
	QRE+XZCOJ7B6nwS/faLPTd3aCf3MqDMTcfIqyaoByPScyfZ+LslcWJeT+6puAw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796391848;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PtsLvGsdkzOOAcIn0f67e++ma6rw8YK2zMlZTVZdYlg=;
	b=hVCYbynlY0kPX/oaWYt8RKgfXuLShOe6S4LylUHt9aMdTEJ5ln/4tbhtmnSqz68US2lBfb
	wXTTr5XNU5ZEa9CQ==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-mips@vger.kernel.org, linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH 5/9] powerpc/vdso: Directly include the generic vDSO
 implementations
Message-ID: <20261204143910-6ee50294-fa7c-48aa-9255-efd93d548322@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
 <20261204-vdso-generic-include-v1-5-8f4ed31bfbbd@linutronix.de>
 <c8d58f15-a47d-4774-a519-b4399d806f0e@kernel.org>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c8d58f15-a47d-4774-a519-b4399d806f0e@kernel.org>

On Fri, Dec 04, 2026 at 11:28:19AM +0100, Christophe Leroy (CS GROUP) wrote:
> Le 04/12/2026 ‡ 08:30, Thomas Weiﬂschuh a Ècrit†:
> > The inclusion of the generic vDSO implementation through compiler
> > arguments is complicated and non-obvious.
> > 
> > Directly include the .c files instead.
> > 
> > Signed-off-by: Thomas Weiﬂschuh <thomas.weissschuh@linutronix.de>
> > ---
> >   arch/powerpc/kernel/vdso/Makefile        | 10 +---------
> >   arch/powerpc/kernel/vdso/vgetrandom.c    |  2 ++
> >   arch/powerpc/kernel/vdso/vgettimeofday.c |  2 ++
> >   3 files changed, 5 insertions(+), 9 deletions(-)
> > 
> > diff --git a/arch/powerpc/kernel/vdso/Makefile b/arch/powerpc/kernel/vdso/Makefile
> > index 0d1a49529885..386eb3778934 100644
> > --- a/arch/powerpc/kernel/vdso/Makefile
> > +++ b/arch/powerpc/kernel/vdso/Makefile
> > @@ -11,19 +11,11 @@ obj-vdso64 = sigtramp64-64.o gettimeofday-64.o datapage-64.o cacheflush-64.o not
> >   obj-vdso32 += getrandom-32.o vgetrandom-chacha-32.o
> >   obj-vdso64 += getrandom-64.o vgetrandom-chacha-64.o
> > -ifneq ($(c-gettimeofday-y),)
> > -  CFLAGS_vgettimeofday-32.o += -include $(c-gettimeofday-y)
> >   # Go prior to 1.16.x assumes r30 is not clobbered by any VDSO code. That used to be true
> >   # by accident when the VDSO was hand-written asm code, but may not be now that the VDSO is
> >   # compiler generated. To avoid breaking Go tell GCC not to use r30. Impact on code
> >   # generation is minimal, it will just use r29 instead.
> > -  CFLAGS_vgettimeofday-64.o += -include $(c-gettimeofday-y) $(call cc-option, -ffixed-r30)
> > -endif
> > -
> > -ifneq ($(c-getrandom-y),)
> > -  CFLAGS_vgetrandom-32.o += -include $(c-getrandom-y)
> > -  CFLAGS_vgetrandom-64.o += -include $(c-getrandom-y)
> > -endif
> > +CFLAGS_vgettimeofday-64.o += $(call cc-option, -ffixed-r30)
> 
> Maybe it is time to get rid of this fixed r30 workaround ?

Sounds like something for you PowerPC folks to decide.
To me it looks reasonable.
LLVM does not support -ffixed-r30 anyways.

(...)
