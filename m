Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487292;
	b=02YloL/H6slaTHZV+I8PbwH98OzO8HavLsvVhBoirHGfWZ1GGLAZD5K6A6uLUylg9+Y+
	 3TelloH7lqcVXPMZRkc7R54ZvR7xopC82GrsIukddoimGC2iZlPRAlSyY9758uOokcccE
	 h70gWXFuq4OstI/Tefn5PuVN3cjowO25X/2nhVZAQW53tUsbBVz/MPRlBulePu1s4rKzd
	 bYKDBd+/OJfwjRWwV8SwW/VdLjz5MIHzHFlc4tAZnPNfM5DwazeRJEkeThd3uPY5fgnLM
	 0qNfbwfuyOnKZKWjCfM4rsT0uEKutPP5Yf4It6iJrP9/e8sh+eBpq7mw3wJvGCpW9ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487292;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O4x6yQAUwl3F853GMSKz8o9BNeib6nbVBZWG/ZaDrS0=;
	b=Nh0+gKzhEB11nQ+eiNLDKeagw0/5VWkfE4vVFK2NxYHeqxW4yySF0B6C69y+CDFrYj7S
	 iuhwdCZj8Snk4DvkZtyrOXi7dvBiNtpRfWVG4kbqlnTB13ntAN9veiKOop+IaQW3KFK7P
	 VrqCe2cHgw2G8GcJ/eVjO52GQzfVm8uoCrJXpy7A4qhL5fiv3qTQLNn6fF9i3vdSJqtZi
	 uihh7ORaBxd0qYLaBtFe/M7bCxIsOzP4AQZjdrZPSCmwVTlRAB4t8tfMZEIXcLYQJU3W2
	 ppYsdh4Cu36dePL0QaVVh/3Evx54LCe1qmhBf2ICY7GMWqBp3eccuPYLilWhG2iIitg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isYS7L1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2590606A320;
	Thu, 17 Dec 2026 06:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isYS7L1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51B731F00936;
	Thu, 17 Dec 2026 06:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487292;
	bh=O4x6yQAUwl3F853GMSKz8o9BNeib6nbVBZWG/ZaDrS0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=isYS7L1EjPg5hiU5/5tMJDEl/9jdK6lu/Mk6B7+03+8vfvH3nzgeP1JbuaBTSlGMF
	 lQHgtMilqFJ+TPB9ITSyie4XzRbw+7AapdH6MjLLQ9Eline6nrSg3nsArhCzz1Wt/4
	 8dbn3aOKl/eVJGwIUIUf+xB2NnAdJAa6A3MCaknbHU3fl2F+Zi09BsXrwqenBCOWOc
	 VCe/0F5lxXF+kiNMVTTfayjs697uwzWEj0Dvr5uWd74p88fdk4FRPOB7ZJycEEncK/
	 mdabkKjvPQyGHpMDdXkeAGo6bnZiksPLds0ldXPz4Z7X4G/j3c+vc2qV5t6EpGnq7a
	 XjqIkVd0kvsxQ==
Message-ID: <sashiko-outbox-274587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v6 03/15] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261217054630.1711222-4-irogers@google.com>
References: <20261217054630.1711222-1-irogers@google.com>
 <20261217054630.1711222-4-irogers@google.com>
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
Date: Thu, 17 Dec 2026 06:01:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] unwind_user: unwind_user_next() swallows -EINTR and falls back
  to FP
- [Low] unwind_user: 32-bit mm_lock_seq wraparound ABA in
  find_user_eh_frame_hdr()
--

commit 9f45695ffb9cc1f005ffe6aac06ec1cb2f4e0f0e
Author: Ian Rogers <irogers@google.com>

unwind_user: Support Minimal DWARF CFI user-space unwinding

This commit adds Minimal DWARF CFI user-space unwinding
(UNWIND_USER_TYPE_CFI) to the generic user-space unwinder by resolving
PT_GNU_EH_FRAME tables from executable VMAs with a per-task VMA cache.

> diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
> index 90ab3c1a205ef..b77ba40589c46 100644
> --- a/kernel/unwind/user.c
> +++ b/kernel/unwind/user.c

[ ... ]

> @@ -90,11 +292,35 @@ static int unwind_user_next(struct unwind_user_state=
 *state)
>  	if (state->done)
>  		return -EINVAL;
> =20
> +	if (state->nr_signals < UNWIND_USER_MAX_SIGNALS &&
> +	    unwind_user_sigreturn(state)) {
> +		state->sp_valid =3D true;
> +		state->nr_signals++;
> +		return 0;
> +	}
> +	if (state->done) {
> +		state->current_type =3D UNWIND_USER_TYPE_NONE;
> +		return -EINVAL;
> +	}
> +
>  	for_each_set_bit(bit, &iter_mask, NR_UNWIND_USER_TYPE_BITS) {
>  		enum unwind_user_type type =3D BIT(bit);
> =20
>  		state->current_type =3D type;
>  		switch (type) {
> +		case UNWIND_USER_TYPE_CFI: {
> +			struct unwind_user_frame frame;
> +			bool signal =3D false;
> +
> +			if (!unwind_user_next_cfi(state, &frame, &signal) &&
> +			    !unwind_user_next_common(state, &frame, signal)) {
> +				state->sp_valid =3D true;
> +				return 0;
> +			}
> +			if (state->done)
> +				break;
> +			continue;
> +		}
>  		case UNWIND_USER_TYPE_FP:
>  			if (!unwind_user_next_fp(state))
>  				return 0;

[Severity: Low]
Should -EINTR from unwind_user_next_cfi() abort the stack walk instead of
falling back to UNWIND_USER_TYPE_FP?

find_user_eh_frame_hdr() returns -EINTR when mmap_read_lock_killable() sees
a fatal signal, and unwind_user_next_cfi() propagates it without setting
state->done.  Falling through to FP unwinding can keep walking a dying task
and record bogus frames; setting state->done =3D true on -EINTR would stop =
it.

> diff --git a/kernel/unwind/user_cfi.c b/kernel/unwind/user_cfi.c
> new file mode 100644
> index 0000000000000..7de53f0f53b78
> --- /dev/null
> +++ b/kernel/unwind/user_cfi.c

[ ... ]

> +static int find_user_eh_frame_hdr(struct unwind_user_state *state,
> +				  unsigned long ip,
> +				  struct dwarf_cfi_user_hdr *out_hdr)
> +{

[ ... ]

> +	seq_valid =3D mmap_lock_speculate_try_begin(mm, &seq);
> +	if (cache) {
> +		if (!seq_valid) {
> +			cfi_cache_reset(cache, /*mm=3D*/NULL, 0, 0, 0);
> +		} else if (cache->mm !=3D mm || cache->exec_id !=3D exec_id ||
> +			   cache->mm_seq !=3D seq || cache->ws !=3D state->ws) {
> +			cfi_cache_reset(cache, mm, exec_id, seq, state->ws);
> +		} else {
> +			for (i =3D 0; i < ARRAY_SIZE(cache->entries); i++) {
> +				const struct unwind_user_cfi_cache *c =3D
> +					&cache->entries[i];
> +
> +				if (!c->vma_end)
> +					break;
> +				if (ip >=3D c->vma_start && ip < c->vma_end) {
> +					cache->referenced |=3D BIT(i);
> +					if (!c->hdr.hdr_uaddr)
> +						return -ENOENT;
> +					*out_hdr =3D c->hdr;
> +					return 0;
> +				}
> +			}
> +		}
> +	}

[Severity: Low]
Can 32-bit wraparound of mm->mm_lock_seq cause a stale cfi_cache hit here?

unwind_reset_info() keeps cfi_cache across kernel exits, and
vma_end_write_all() handles 32-bit mm->mm_lock_seq wraparound after 2^31
mmap write-lock cycles by resetting VMA seqcounts, without invalidating
per-task cfi_cache tables.

If a thread populates cfi_cache, stays idle across 2^31 mmap write-lock
cycles that remap a cached executable VMA, and then unwinds at the wrapped
sequence number, find_user_eh_frame_hdr() reuses the stale entry and
produces an incorrect or truncated stack trace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217054630.1711=
222-1-irogers@google.com?part=3D3
