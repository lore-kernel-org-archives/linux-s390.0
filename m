Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797487205;
	b=tzF8dI5ffv62y7Tq4z6/jKk93UxKuhlNouNdg0W4sPe1JqZKVcJz1ryDUaN5PnWScPAG
	 k49z3X7ec7/aDXGd//UhpJ3ey+x8vJbQ3lt9vSzC0u87EnBVGxlZqENQ8m6zJwsqHXpfx
	 4rxVEsr09ugE8R9lPRGIspT7cVCRbX+lhczjp+Fn/pBUSMcVQ2gRVGVoJZMZ6OVv1ziLP
	 0trOAcimhnTF5vHeX3iwyHYhSo0s4xzVFpqksMhSfwvXdd3yUwcDLMA0bIRlpuq/a2Mm+
	 EtK4eSxnuF2Zfaq/kV6aA9JQTruwVgh5WNlaIPu2WDfUpV28knGXBqdxPqCuNHfLb6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
	b=cFGnVUq8T8o0Mg8d0lxrteNyBMo0d1AYtmQviHPyQB4ZZMF12bzasXOxkypQdCsiRKoQ
	 m1/FSmDLoEeM51xIor49hzYHYeO48siRfWPsPFrkDueWB8EUaLNbCT2z+idrQKoNGg6Yy
	 4h9IzFUBnyhTwcoFBKkatXWe0c7ptgp37V6+Brds+3s+DE0vb6yTB9BwYA+6LP8WmuJh+
	 k1VSLt3s6UrzqadWrqyj5uyyqKcWUP1GfByPZIZzAF0AROLEt3Du8oASPNSrNjC5I97TV
	 7DHFbmUFzEPp5cbfN4nrsxbuIgsC7cZM8wJtB/IVx/eLj1VXLrxrU5eezwDk20qLtew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n+jPJRJb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62893606A31D
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 06:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62893606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n+jPJRJb
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-560369c1dbbso180261cf.1
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 22:00:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487204; cv=none;
        d=google.com; s=arc-20260327;
        b=G3nKt59CNPDXHzU6UUHEhV8lVB3ERzOnjDVGhpeRd1Q+1Pybsmv0iIx5/h9PcHUpmm
         ZNefRn8+u6oeqA7vml9lVfW1obG4INNPohKqnW3PjNhjbxVPZ1+f5qLlZSfzbCF1Dlbi
         r7IyUzMe0Dv5Vzt5bW5Dz9YLwZYo/H/l9VfyLdMw5wMrMktM0UIAaRrXGGD4TabJtvXb
         Z+XmBmMDjnoamLHkgRKNE99jYpfMmMKwsa1gCpSOu6FmNlr1QYA5LKV2LYCkW51Z7TjV
         1WWB6VON50m6RmpzQ5sla0XkSN3Yd7W5QI2J+WmTRToB8YvAQ//6SGbPkI4D5oUGzUVH
         tGvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        fh=GU0EMY0ipbrjLYKUuF7YH0PfD9gxhQf+wBGdII6S5z0=;
        b=gFKzEGJPjmrFzgrPyOpGFP4GoqEAE9CGnTGmE0DgCWaQ7KINhYf7C2+eHnWD30SgfC
         chqvOgCwK/ADVyhb/xT7NEi6Xiy+d6Qe8qACQ13+C0VygWlmJKx0PNy3XxLvaH7IbVBR
         TjlFsI8HV2SKWsOKH4V8mImtbeVh2TwOt7nmlMZi7K5M097NM894G9t2dAUZAHWrNZKi
         cxUkFfFUf5cr2BbvZohVyA81M3lPRj8KjVXr+WMrNQtS2GxQeEneBjAqgPMQpKVuE8v0
         FYupu28GObhdk3o8LemCHNp6OtNKoi+bg/rwa1z/Mt202KFZ1G26yYwtCndbDAckLygS
         09og==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797487204; x=1798092004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=n+jPJRJb5qw+IFVyyNJwGypjHAeGLIECx/fW1mDG+hw3KWA0EPO4YKb2GO8bzFCysJ
         9ejFmQY5E8MIzX0Wh28nUB+lHozPY9hJPsilWjNOqZmI0HgZ7b4rKNMcEG5S294jus71
         /rVBMRkHXf2/tvkZH8iytS3pf+gIxrLfshBLcWkXxcRIBbqns88Snhi6/7mHYwDAR3Cl
         EotqGkkAZq8MAtU7DGnYD/MXr6kotPDjdmMelYAGXXEVYS57NyCsZu3Apj/3zx/KxgCu
         XX/s8VxXTm1MTPayM4SWh/FeZa7kJGzZ5P+yC0FkGtlFh8erV5LNQRY+jenq3ZOzuxeL
         wTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487204; x=1798092004;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=kFeZvUNg1VgtqXQ8dQhIuiL8AySmfC6GKel2OMX6hS1HuZOu2FfctPvpQ5rzgWLW3z
         QszI/5nwkwZI7Iswz8RJ7UcvZFGQ4WKr41ss3JbDaRQi19yUHIxSZgeq4wP8/wK2hdOD
         JmwqH8OhTqAruN0sAD+lzmuxzGroms9LbORtQhGwqT4sv3yjg0yvsJIMGssAp5I4m4Ni
         G51H/3/dupYGOsGzMDabElHM2Qjzw1drq6zLJAn5YuoF/u+YOrWM1k5CbMssUifz5y27
         htADvIXhcdAybq+NLCRr57UdU88Y7+FAoFsnrucVRjxq/ojXqyQEMh8Fs24ROn8oynuE
         +pLg==
X-Forwarded-Encrypted: i=1; AL+hErEottZGxZpzmdOeiUDaNEJEmcXAtXJGmAP6RPWSnTZspxplacd23JUL9zByI51fB2DDE+452nZ5iWBM@vger.kernel.org
X-Gm-Message-State: AB4q+uG0hhRbVuei1w5gnOulHP5scEf+6uQj8BusfEapBQq5Rz+Nb8IB
	tY7KaVWuuvc35WnaeTj+jkI84YkNv2J1Nuf5kL6Ykf0PuUm0WXPWv3UyFsyuzacErWzpYyIRRNb
	bOVrjr9Ttf0UsP8FHNmDzLZSE0XXcW9oUfEV5ouQK
X-Gm-Gg: AZFdTZfu/oSL2HPg1j+4B530uak0qm4kBn/LzJU/l/lmWA6eY/RRxkg7zpF6qIZueDJ
	xAJLlnf2ZaO5tJmOd3D/gERfOdNM2ULOE63L25q/mOg1isi9vKWKSAcMMdzUWZRrUUYL/XDlOet
	/E9AhEPjeHsexf295cRUo2ePSWnGiX1NdJHCYrRSGVn+NSKby9nReiX4yyg156i3MQSZ1rGysgm
	8tjsRARtRlW4L7yQoQITa+V9mNiOY0wxXdSYY+bhMChLG6QCZGUhoI53r+leJOHZh82moUzJCZj
	61hHfE6/AyYhOyq+oF+U0P0YY4XKx6MrJpSnzhMjKRFYpYbT4KCbXOxh5yIs263i/BPxVUjamCz
	MaQ4VWWFThwRJ6uttlBtBt2uApWYzVqo+hIN4efj4KBHasQ8gKflKLsrUYQ==
X-Received: by 2002:a05:622a:410a:b0:560:2907:1a61 with SMTP id
 d75a77b69052e-5604af6eecdmr7323851cf.31.1797487203609; Wed, 16 Dec 2026
 22:00:03 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
In-Reply-To: <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 21:59:52 -0800
X-Gm-Features: Aa3M54pbfH-qHn3TWg_3psMmlg-B3dGPjeE1zSB75wh8o4wIjuRaQELFJ8zBVEE
Message-ID: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Borislav Petkov <bp@alien8.de>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:52=E2=80=AFPM Borislav Petkov <bp@alien8.de> wrot=
e:
>
> On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > Overview
> > =3D=3D=3D=3D=3D=3D=3D=3D
>
> C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
>
> Stop spamming!
>
> You're sending a new version every day!

This follows up on today's SFrame meeting and was requested by those
attending. I'm happy to drop you from future emails.

> From: Documentation/process/submitting-patches.rst

You are quoting guidance on resubmitting the same series or pinging
reviewers about the same series. This isn't the same series as made
clear in the cover letter. Indeed, your quote above shows a differing
number of patches. Anyway, don't let the content of a series of
changes get in the way of wanting to shout at somebody on LKML. You
may want to watch the youtube talks from LPC on AI code review where
the expectation of slower feedback was called out as being
unreasonable.

Thanks,
Ian

> Don't get discouraged - or impatient
> ------------------------------------
>
> After you have submitted your change, be patient and wait.  Reviewers are
> busy people and may not get to your patch right away.
>
> Once upon a time, patches used to disappear into the void without comment=
,
> but the development process works more smoothly than that now.  You shoul=
d
> receive comments within a week or so; if that does not happen, make sure
> that you have sent your patches to the right place.  Wait for a minimum o=
f
>                                                      ^^^^^^^^^^^^^^^^^^^^=
^
>
> one week before resubmitting or pinging reviewers - possibly longer durin=
g
> ^^^^^^^^
>
> busy times like merge windows.
>
> --
> Regards/Gruss,
>     Boris.
>
> https://people.kernel.org/tglx/notes-about-netiquette
