Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530758;
	b=dD3hBhMgpeBnA85JFkVQnOSzgye8Jd78Ay8ggQEThT97IOQaoKoOgDcWRQwNnfRUtrD8
	 6hZgl6rl4/VSxUqF0UIm9YZ5bLG+llwSasNBY542G0bbOmO+y/1KU1rKfOB1O8VxVksaY
	 xG0n1mns/64IkA/tDPka/VtGbZ/r8nziLXisPt/cOgc0nAG/z1L8pdHyV7Nwux0CP3jKA
	 Y0ErmJgtyijGmAvp42D3WbaenEZXab0UhuShAUZIeOUxuCFwSfYZIQ4tmI7S+0ER6UEI5
	 Nv3gqALrkIBDnP/X2kvFXA81/mHjhVjEVJ5dk4PuexXhIls1Z7crai/NR5Rs2R5XQhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
	b=TKvd37Qn/85mbXYA2xFXw/fic2CRIfjN53XQsgRjNm/XguCVEM7/z17a5bkeDRO3nh0d
	 Sl7ADfQ4elulSvO64ZsRF9ovJVEJpqkmlrgJr+z+iPXdxJKw143gkzKM6R2kDs1LZ7LS+
	 AVIxrF0xW/pO2FMMv7Pkox2Cs2LD2108IRFvBGOC6JD893mEAosyi6RtXgdyZRG6Fuknh
	 mgcQcJ4nCIa8EZEfAAMdAH7EnRJ6zmOKwfGnmpJCP0dkNDpNSyJewW6PccCAiuuusYdbi
	 b4W5bE8fwMvGG6wTagKNxY2zhTzrQXaj5yfNy/O5BA6nJLzDxdqkSTMcELjCEN9WPhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXzXT6GW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED192606A681
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 18:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED192606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXzXT6GW
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-560369c1dbbso3151cf.1
        for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 10:05:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530757; cv=none;
        d=google.com; s=arc-20260327;
        b=ex/gUbSmMeANefkgTyWxunww74ACIV6fsbXZGCjiccffi9CoU++NwGAgs3nf0X0VDQ
         5KqffmhPIDEpZqWK8InJBevoScIj3G1/97xgAyw2sZdharT6dqgdx6Uv4ngKCg10E5JP
         XfdzVhexeaQP5kkuBO7JQ15l4Z9jyFnh8VnI3SG2XDaqNf/jflEIAGLC2a/mloQv0cED
         EBLYPbWiRTLvdBDpL+oTef/F1f8Ac2wx4WVsV0u8GjJCp6D7leHWLIVRyG43i+cf67YL
         Y5DrreDoqkBI6Lf8MZE657cOTEHZpNmFlnuDJJTX9XVhN9r48OTRATZAd6rGYVQxj8Ct
         Fijw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        fh=i4vJ4UBzqiVirN6R1S20HZZAq43LZu6+5O67pVZy6Pw=;
        b=rQVTuz/VPphPxcvPfgHk1ux02poOdqPzAilk5DdaYtYCnJRh9PhUHQfoUPj60AKh0J
         gzCCNFmDYpsYTWl3cfrCyxA3+uygPM8ecnqESSFxDssAbbbkB4TywcNc+TZ1EGUlzeE8
         XFxFwhEcMSFiI8jOyqEGH4NmN4EKmhJzobzlq5oLh/TbJjnSSeR6oXZQJfCIIoyirx2J
         6TPgKRLRtTiFIA4yb2Xn7/vw5OnYabUPWgezdPUNOKOJk2AMAWlED+4kXWsJ7d0UxgVD
         wh8SEexHBTatMLAvrHXL9IdqnwF3i877uSBOTjiiN59vtNELDmvbC2nP64DuE+aY0yCE
         73pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530757; x=1798135557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=KXzXT6GWTZzpOEuJ2rtd0v1JH7NovUCB5RAC5CYFvXtRkZAnXWSUZUtegyaC48YuRk
         EIpzNW+9umsXzftYSs9QysIxybeGCv83O2X8ljPLXZQL00bFsmXHiZoBkAXmjzGZaKqh
         7Qw7Etytkyppi5h3vDds8vWfpGz93KtFniPQ/tk9ejLIch5ohuGpD7+rxCz4P6s5yJ24
         15lBIAs7JUTKWpffe7+otCto9udakpZswTPNQuc+HU7XlSyc6xhZ72GI6l2o+yiVarsb
         vP8jwHUNL10cg3aZKp+wknY+fywZdtD8M4JKXg1yV0W8f2HwFKdAZ5a75Wlv5MPoidSV
         Hwyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530757; x=1798135557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=WGT3WwfogPQ8h+f20X8DdzBA9qNN8m4OK6O5vzMZEou9LV0pB3XSTkttfNF9Gz7ecy
         wNp4PfxIDmipm3dgyR12P+0emIfygnnVHgYleHAt1ohBvMt3ELJHCjEozd9T74zS/eFu
         Aq3ptJ/dADHUDf2/nAIH4usJYRyB8PrXjmDQlJDbLdjb7sTHo2IWAEykPjW68WiDAyc2
         Nzz+mvoDM6t8ZRLtamqRvB7CRPLoWclQUNVfqPUYBvUdJQzl8q78zpf3hef77jywgXT5
         C+IVG614ny14tRv+IXMp7w2ObYko7WuXwpX/lOxowdx5qTac/EUW4riVqVpw3PdbGmGE
         b3GA==
X-Forwarded-Encrypted: i=1; AL+hErGUlfopmCccKgBOSU0PDfQAlDhrKOXeProAgbxjU0MSGdqrd+Koup7Ck/PrsfDS0C5nb+GzP2eoRp33@vger.kernel.org
X-Gm-Message-State: AB4q+uHBYs+7EYS6ZIPuiZDRkNYa0Rub0Q87jzm9DyqEYzlF4+M/UdWi
	xz1s9fwdh2WjcIpCkMduOK+J65yo4L/4MdJOnGK8Fw1PCYvSK+Z1BwzyRrGCjPH5lUF38PQjp6u
	JB7d8nUfw6x3R0B2li7L97eScKntASnk5/TXnSZHn
X-Gm-Gg: AZFdTZf80b9CLEGPM3BBk1JdQbx1dpR6QOSNqA1foUJiZjL6dmkTkr8jPdZ1VEbnKy7
	kY9jhveSGcZfTCvnw8Wf1Huoi6znZU+D99+wZzzXwWYVGOCAh7dDKWddCuER77HCxRCuPSsToLO
	rIbXzJCVQDQRdYJcQVqoG8IfHZxJ6fOOYF1ufFHJ/I/TZt/9v1FCZI86yxYWZBp76CjP+TFW/P/
	i+1GxRAeXHZFoVyzLvTQbZc3rQe80ticCC2+yCuaZ/UEZgTeEwIWLSov/m8PjxTcN5d6miFVwS5
	jpv8V7TUamqVpgGv67HHNXzKvaM60A3xRK2GSG1zY9CoNkOdMYelHZ0FU6aRmOfGv1OhbOUKNJe
	SSjTEfehsld2B0gchX5w1rROlCKvIJX0EYKRHRj0R6YZpzn7riVddIlId1OT8lMaOCHxLWUkTsX
	/Na3dOWqHSr2LA
X-Received: by 2002:a05:622b:3cb:10b0:531:282:6560 with SMTP id
 d75a77b69052e-5605aa5c4f6mr1627751cf.15.1797530756333; Thu, 17 Dec 2026
 10:05:56 -0800 (PST)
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
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
 <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com> <20261217085607.24ae69f8@gandalf.local.home>
 <20261217105937.13df4392@gandalf.local.home>
In-Reply-To: <20261217105937.13df4392@gandalf.local.home>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 10:05:44 -0800
X-Gm-Features: Aa3M54oF9UaPOV2K_ILjc_RhiGFdV9-zZLFpET_u2QDRhJ883n39BTmCWUeo7Ew
Message-ID: <CAP-5=fUD1XVa8s2i5pBSm+n1cjV5cLormcvBYUnUxvazK6PxFw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, 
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

On Thu, Dec 17, 2026 at 7:59=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org=
> wrote:
>
> On Thu, 17 Dec 2026 08:56:07 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > Ian,
> >
> > If you do have changes before Christmas, I'd like you to send another
> > revision. But perhaps trim the Cc list.
>
> If you want, just send them to LKML and linux-trace-kernel@vger.kernel.or=
g
> and leave off everyone else to not bother them. That way they will still =
get
> reviewed by sashiko and I'll have easy access to them via patchwork.
>
> I'm surprised that the x86 mailing list doesn't have a patchwork componen=
t.
> Well, I'm not really surprised, as I know the x86 maintainers hate web
> interfaces ;-)
>
> But what is really nice about patchwork, is that it only displays the las=
t
> version, so if someone does send 10 versions in one day, only the last on=
e
> is displayed. Hence, I'm more immune to the multi-sends than others are. =
:-)

Ack. I will drop everything other than linux-trace-kernel@ and
linux-perf-users@. Often times it is hard to know which exact list
someone is subscribed to when they complain about volume. I'm not
trying to flood anyone's inbox and care more about the content of the
patches than their delivery mechanism.

Thanks,
Ian

> -- Steve
