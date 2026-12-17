Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487383;
	b=w48rAErgs4DaP1Pt+p5MfYedohMCFKychUAYZ0GOH8MQcD6SBcMXhL+Yiwzay1fHFJK5
	 l3kwd2X1aNCoxaf9dWiipYcJOWUTwfKo4SOQ0bXuv6kjHwTAEvj0VaI/9ydRYqpoCSWP2
	 utTKJ1xgjTHjm0zUZzrWiMgLT3+7IBLSxJ7umeTi9yzccGukj5H3BqDuK46ntCDiq8jch
	 gvB9SWxew7G+xh6vhRTog2+VuVOaLkMGf4mgDsswpBqScZrW3EIOV8KW/H6h9Qfr2xKI7
	 Wh4K7rgyct1wpk0Rk7ehNpy3zETmnXx05b9lnJtIWSi8exfjUf1agcKdTBjsmRDdKZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487383;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pyfNU0x9IfseM6R8XghQ6UZn8Q07Wt4NYl/RFsWjz6Q=;
	b=vYcHUpZFNvr1QF/1RSD84PhStmv9gBA1cYi4OMj6i+5tt+FDzquOJ88gvXoltmorOuBO
	 kTGD9Ph0xi5qUJbC8eQIVDvAK0Lx/EqGIN8sc8+R7M9qaFUESMUuBlcqzL9oIje1Ote6K
	 4JrjmuG3RtNbUDwMI7jSpmgRgovRZ+r374GlxWSih6v6t4iUCluqhFdlqpV2K2PeqvV2h
	 86WtnuBsn4GJRQJUERGTuFEK1wIckthdrOLBCpAPKQk2E0AW7V3JSrwtVo4JAfBlybexD
	 j64MEeByZWZW4Y1y4354nCB7ILXHCIT9kYcp7TPgNybEHZ9SE70d/je2MUfzU8jAq1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6zaFZS4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D35606A31D;
	Thu, 17 Dec 2026 06:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6zaFZS4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1FB31F00936;
	Thu, 17 Dec 2026 06:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487383;
	bh=pyfNU0x9IfseM6R8XghQ6UZn8Q07Wt4NYl/RFsWjz6Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d6zaFZS4AlIbrEum1Bxmt1mYU/8XWOYrkjcp7q6kHi3iT9DsfOL/W8ynIr5QB+Hn7
	 C/FKN6wITvjDwXTV/79ecykHqxoTaj/pfxc59Dcms7vb2CLsVP5HDBVtmV+B+JFvkJ
	 el9uDrgqBLi7HbvZXvyfSun9oNGTKJO0REj2UHcQxEiKXADgbyzm5SDvc31XbjE5Q0
	 23H22vBPmK6RTVa/NEJMJIt1ESq9jagkR5keNX7qyLEhqJWy0uO+8IALoaVgP7L/M0
	 32iiVlw0u1Ae0BAvHwPH2jzZnZh4HuU6qlwD7Tq+RCo9TrrYNDaUWkUhRdYXx8eNKX
	 pzUzliIF7gBMQ==
Message-ID: <sashiko-outbox-274591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v6 12/15] s390: unwind_user: Add lazy FPU save and
 Spectre v1 guard
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261217054630.1711222-13-irogers@google.com>
References: <20261217054630.1711222-1-irogers@google.com>
 <20261217054630.1711222-13-irogers@google.com>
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
Date: Thu, 17 Dec 2026 06:03:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390: unwind_user_get_reg() FPR path lacks array_index_nospec()
  clamping
--

commit 485055e84ba46cbccfd5f99faa7cf5b3b6018a8a
Author: Ian Rogers <irogers@google.com>

s390: unwind_user: Add lazy FPU save and Spectre v1 guard

This commit defers saving user FPU registers in the s390 user unwinder
until an FPR rule is actually evaluated, and adds array_index_nospec()
clamping to the GPR lookup in unwind_user_get_reg().

> diff --git a/arch/s390/include/asm/unwind_user.h b/arch/s390/include/asm/=
unwind_user.h
> index f172b988396fe..94e81a92dce36 100644
> --- a/arch/s390/include/asm/unwind_user.h
> +++ b/arch/s390/include/asm/unwind_user.h

[ ... ]

> @@ -111,12 +114,19 @@ static inline int unwind_user_get_reg(struct unwind=
_user_state *state,
>  		/*
>  		 * Convert the DWARF FPR number (16..31) to the FPR number
>  		 * (0..15): rotate the lower three bits left, keep bit 3.
> +		 * The explicit bitmasks keep @fpr unconditionally in 0..15
> +		 * even under speculation.
>  		 */
>  		fpr  =3D (regnum & 3) << 1;
>  		fpr |=3D (regnum & 4) >> 2;
>  		fpr |=3D (regnum & 8);
> =20
> -		*val =3D state->fprs[fpr];
> +		if (state->fprs_valid) {
> +			*val =3D state->fprs[fpr];
> +		} else {
> +			save_user_fpu_regs();
> +			*val =3D current->thread.ufpu.vxrs[fpr].high;
> +		}
>  		return 0;
>  	}
>  	return -EINVAL;

[Severity: Low]
Can the compiler optimize away the plain C bitmasks here and leave the FPR
path open to speculative out-of-bounds reads of state->fprs[] or
current->thread.ufpu.vxrs[]?

After the earlier GPR check returns for regnum < 16, the compiler knows
regnum is in 16..31 inside if (regnum <=3D 31).  As noted in
array_index_mask_nospec(), the compiler ignores speculation and may drop
masking or lower the permutation to an unmasked table indexed by regnum - 1=
6.

Clamping fpr (or regnum - 16) with array_index_nospec() prevents compiler
range analysis from defeating the bounds check under speculation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217054630.1711=
222-1-irogers@google.com?part=3D12
