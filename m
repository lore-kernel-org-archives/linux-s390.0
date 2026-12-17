Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797514814;
	b=1vMxvV+FvA555DTkTh90q0jqU5Mz4UAZxaVFqdmpYfuUeFbAxHJagQThJyS2a/gxc85J
	 JoW3aO2DoFUkocAq7j4KitZYKk3xkJtGNwgwiSQPIQeXZuQq4+cJGLIootyKcnKPn5ef7
	 la8kuNVnLqP+ixZ833oO6RpMYDOqwB8vrQ/AREQgKaFL/4c6ikOTMBvWHLyR8hY+N5Qfw
	 LKwj+dPcPqgjBLV1RFxEyjZM0IjbmUJjJBqwirLKpPYwfqg0ATtRjavBFJ9j1laaVAGsd
	 lL6Q83DpG8iLu1EESqCFXaSaXAxJAwv2qn9K/ZRabcjaiv309kdSC/qX9sf1WfqZ0kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
	b=xpHmJcam5o7D+yF6+91UE2zpZFXTdghQCf8jpkTjMl92MCvp0szk1EkNYbJ2dibhf0Sr
	 7Q/0N8Hr4msdUf8SEuKMTmJMaYZm9adswA7V1fHAZZP4QQ1oIARx56uHOMYvJjsS6kqb2
	 Q3x94AnD62WOb7gjOzQ/Uf4HIoT5kKD+BKWgH3gLF0OoypHHQC3Tgrsgoa2/ZSv/ys2t5
	 PC2ySyZ7PiGLMTy920XGXEtoFbnMcK9gDCLdj0ilLGg41Hw090z1hKAmZGSjFxCeECBrw
	 u7eDGTXpVpy/IOv3+pPmfxp+GSUAvwnTRQ8WpHPkds3/TRo+dN5QkFZWSwMmX1Pue+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PzDw0G0K;
	arc=fail smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C36606A323
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 13:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C36606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PzDw0G0K
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-560369c1dbbso272921cf.1
        for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:40:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514813; cv=none;
        d=google.com; s=arc-20260327;
        b=Se+AsQYbekRVKrn5MXkNIjq0UxOnKpy8k6aTxgRyvpzdIpnd1i2K9xPov3Y56In5MC
         apO94EOAuwbifWgc+OelmI174eHBF//aY52K7DASl9O2YYTXFGg0ibRIruvbcyZ/IesO
         a+TzLIXGiavWa9WGs9j9G8yk7QRgS0PjKg7fV1Z3Npgx3j0j9LO6wQ12JcdomfWwB6Tl
         b/GhkqmhBUcq3wvSyxX4jHwVb5ZNwZfuQ5X2kptzP6G3Kd2krnZFrmcnELtcJt22npM7
         7CB/BSnyuFJablCvBTjs+vrqQ5cgd7iMB57+HXX9y0ievMUwKbJo/SZT5g15Koo0XV+X
         xO2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        fh=s078Qw4iJRHfTsqP0VwtfAMktghKUrRXH4KOfc6BGBU=;
        b=KwwfHf+dNIE/Z/1mZX2+U8uI/Fvdb/4TOQhBNqyS8Kh7TLv0mgu78x3IleaojvlKcz
         t0aJ3bz1Uzdpl9MAmchX6hYDmFAXhSpH4QgQnxcKj0+WftF9cP5H5uY0TCGrQyahm2fw
         t6bO+wM0KrHmH1OEf5x9Vl0/zvQiyKZYhks1dvWeKFXh8wwYBQOyn+2qteXMa/9P+rSN
         oA8++paA9gDHgN0tHdvATuCDAUUdw9qf7BBCbwWDPcqul7JxsMEfKq7zA7NRti15y+Bz
         eIQVTVUJKBlHR3Q1tgMDVMIUTvAIBQIujbThCHbWiH5e/G/KWANhBplHb2h94cv57nkc
         B4Fw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797514813; x=1798119613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=PzDw0G0KUYS2ZoqUaSFBpIOgtuc03dO79PYcs/nLtvIGuRwvL0Ov3hLUcJVLarxve6
         mbX1icl+OPuqt3OjfRxj2d/Z8hEYuaCtPZ+O98Xaq7cdEC72wsEcca8grDyz028/LLpg
         3K5Uz67WW6Nuk4eT+2oE+L7QBboHecSWvP/iDCFAQnHNRPjPYrhhU19dfFHXZR/osaNL
         tSUp9gF22M/u2dguZoNPmfiL7WpBrYo+VQVxI7vWcBZHc+Uaa1K1CrRa5JDMncTJsgIc
         up5UaZqvXEFCtUfuxa6pMFyUXH9urjxGZsnvCWudL0/U+2yR7uNJbS5yYzblLXSg045V
         sGlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514813; x=1798119613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=MP0QHwC9RaBcqSWzf2Uo/bsQOYoMY9ghk4fJVixX8Ki6mSTs9iGJ3a2+FI+zdmFTw7
         IA3FMtrel445pxH3RDp4egLKYY70J+2gCSy013o8v1w8y5jhrbEZFZ+lu5jwHN7Ztgs3
         Oemlal00uj03qIsvB+ZsvFtVLyZHFTbEhd3sVGi0T9eBS8Jq4G7xepP4F0Nq88sgSXET
         jLjWYOVY5kgeHOTuNgTcVrJ0gzf4G1xKC7Fivxk1nnIHOEbulSkaAb8W4hlX92Ddba3+
         zFbA2kFALtJoUMGyREZNgQxjQUl/KUv+7hnDH+2RiBZ4D8MgC1G2uATQ8g9Bmz28zzLl
         3mrg==
X-Forwarded-Encrypted: i=1; AL+hErHorV1x42c5AwPFgkUOy2X9UKnrgmVTK6GjS5RHYmfxWyN9kgF00NQbEUsz193HgvM1NdnCs1vi4mjL@vger.kernel.org
X-Gm-Message-State: AB4q+uGqmCfP6V/jZJ9XNt17F8vePLWiHwmoDPAq9pzUroAKTo1kZ5jp
	U7+GKIb1hnx6Jx6Pe7bf2VYuc8f4ZrakjDHdT4efpA7ji7yJ77M6VsQW1I6dAOQAiZeLkZnN0za
	AYL9TuVbKQxqmHkhuZU1k/rXRbfRsSWTHAVWiriGa
X-Gm-Gg: AZFdTZct5bFlnUawsJoNmQqc06UT2ipgiTVGDnMU7t9/Gl1MXw0fT8upd6ogihawLpi
	DorkX8FLose/TFUPanzTeoA0NUVCOlQNaXmkwovxsex4CrU7eJjLGjTktBCZ0lhVPUSuo1M22ss
	XzRSK+8x5sLiVkC8Aa4eEHmtBQdzRcvciW0396vWgx3NwgY47dNmUBftPSkJzNVvhX/Mv2oo8Rf
	1wZSSdVVWHgSCM7XBzRInYI8q9deWJ173nsLtSga0QyUfwNAqzQMbCwH+uZ9ok855dXO0DLjMns
	RdNOFHzZLfC8lMDRHwbw5oZ7lL0NVl8DBWU6T8saryqiULjjxyVcdQm2EwDHJDiCasrkX7QI5lO
	ZMKBXX2ZYxlnowHDRZQuHQEkEnoDZD7pZjJpKRwe8cwt+SmQZrISFqx6wQQ==
X-Received: by 2002:a05:622a:5c10:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5604a199a65mr11601241cf.7.1797514812594; Thu, 17 Dec 2026
 05:40:12 -0800 (PST)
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
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com> <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
In-Reply-To: <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 05:39:59 -0800
X-Gm-Features: Aa3M54q_IzCpwNPkkOYKe36jdV9YwGkMFADHtbKF2CdA2RIavb7Oka27OicZ_io
Message-ID: <CAP-5=fX4vh-Y_7MY1++avQPveJhT-+qQu9HiEGDid6M3EfPSkw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Mark Rutland <mark.rutland@arm.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, rostedt@goodmis.org, 
	jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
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

On Thu, Dec 17, 2026 at 1:22=E2=80=AFAM Mark Rutland <mark.rutland@arm.com>=
 wrote:
>
> On Wed, Dec 16, 2026 at 09:59:52PM -0800, Ian Rogers wrote:
> > On Wed, Dec 16, 2026 at 9:52=E2=80=AFPM Borislav Petkov <bp@alien8.de> =
wrote:
> > >
> > > On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > > > Overview
> > > > =3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > > C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > > C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > > C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > >
> > > Stop spamming!
> > >
> > > You're sending a new version every day!
> >
> > This follows up on today's SFrame meeting and was requested by those
> > attending. I'm happy to drop you from future emails.
>
> Ian, that wasn't a universal sentiment from the people present in that
> meeting.
>
> Steven had said that since you planned to delete stuff, it was worth
> sending a new version with that deleted before he would review. That
> didn't need to be *today*.
>
> I requested that you wait until January, given that people needed time
> to ingest the series, and it would trivially take days to go over one
> version of the series.
>
> Going forwards, please wait. This is on my queue to look at in January.

Hi Mark,

When you expressed this in the meeting there was general disagreement
with what you said and people said they'd prefer I didn't wait. Given
the limitations for your/linux-arm involvement on this series, I'm
happy to drop those parts of the series going forward, making ARM
support a follow-up item. Let me know.

Thanks,
Ian

> Mark.
>
> >
> > > From: Documentation/process/submitting-patches.rst
> >
> > You are quoting guidance on resubmitting the same series or pinging
> > reviewers about the same series. This isn't the same series as made
> > clear in the cover letter. Indeed, your quote above shows a differing
> > number of patches. Anyway, don't let the content of a series of
> > changes get in the way of wanting to shout at somebody on LKML. You
> > may want to watch the youtube talks from LPC on AI code review where
> > the expectation of slower feedback was called out as being
> > unreasonable.
> >
> > Thanks,
> > Ian
> >
> > > Don't get discouraged - or impatient
> > > ------------------------------------
> > >
> > > After you have submitted your change, be patient and wait.  Reviewers=
 are
> > > busy people and may not get to your patch right away.
> > >
> > > Once upon a time, patches used to disappear into the void without com=
ment,
> > > but the development process works more smoothly than that now.  You s=
hould
> > > receive comments within a week or so; if that does not happen, make s=
ure
> > > that you have sent your patches to the right place.  Wait for a minim=
um of
> > >                                                      ^^^^^^^^^^^^^^^^=
^^^^^
> > >
> > > one week before resubmitting or pinging reviewers - possibly longer d=
uring
> > > ^^^^^^^^
> > >
> > > busy times like merge windows.
> > >
> > > --
> > > Regards/Gruss,
> > >     Boris.
> > >
> > > https://people.kernel.org/tglx/notes-about-netiquette
