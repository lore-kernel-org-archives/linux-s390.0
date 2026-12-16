Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399774;
	b=19RBsr4c8zzWPXPlNg/eJ81SUnkFm76cTWhoAU3MfrpK05x5l3+YZG+RA/AuWJP85ZvV
	 E3+CqV1yYCBNSAxFxOGd7PYWIFlLiKlj1Ra7cHbgxnZq/0Jyj3JebIvzOAxO2tp1YcXHa
	 vizSBzjVeYXbNfqgbK8XNYfuip1jPs3SaiBneFR8A9wmb7B1HhJesh+2ZuUwse5m+L5vt
	 9AteEQgmrZfcCyCjTp0ewji9fMIs+PpqjRs2gVDBxNCDbN3wW54UDH31MGYsOEuz6oiBc
	 g+E9tNtaSs7EcAaxdbiTO7ecyk6ZlHrx9OW49V7SBVM7/JKVcriJ5vSE1TtjaNhDnAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2WPz9UdedHT+S7/JKm2OfKEFSWO0NIapsIK0o+15GW4=;
	b=lgOLydY8BuX3QcYMAhWlBjWC3ZTogKdORs72u0Hr1vfaAuHxaIZkpV1kEB/CU6I7AUeB
	 8uM5PwnQiVKvJXah2gjKc8hUFT+0L+wEQL2vbe6ciF542vJXOJlKlYPFNhkyQi+TxNxHX
	 WWUxQZUtSk+3HwZSEmQyw6cnHFdNXrb6sy3AxnWIzw059KFSJR5ZW1zn1LQrfwYQFJwdJ
	 GWGn7utJN66Be5deuUYsgeD/7PLnEiTKDDG1lLk+TMbDCDrymZX6/L6VEX53J7PdQ7i5B
	 a2E4AwiMNFNC+kIm/JtpeAo7PlZ4ve3U9/3dEk8c9OBK9j4VNeNCuMm8iTD0n5cgCgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQwz8lne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6A8606A321;
	Wed, 16 Dec 2026 05:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQwz8lne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A944A1F01562;
	Wed, 16 Dec 2026 05:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399774;
	bh=2WPz9UdedHT+S7/JKm2OfKEFSWO0NIapsIK0o+15GW4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JQwz8lne+YH+cH9jvoP94yuscLMWcRAhicOo3IMQDZfzKd2vqkEMUpFcMAKY3BD5c
	 ubMvPRKZMh4RNzLhdnucS6N1CeOUTysT1hUKKXzNXi+oFw041uOH7Pr8a6oWNFx65B
	 wZA89apF0Ejr78NLbRdQQg1VyD17xVWMK9RaHKByA+Yp6KfT5oj9I921KqZy7Qkwrb
	 YEfrQprB3hQUwokiPzKAEccWXOQLMJTUiQjub2Y4JY0vGRO005ePnHezrOgz19tIgq
	 +ZMhKYvZibHKykaTu9iJG5GGbekTTpvhePYiL9geJt6nm0x5nL9nNfZyLuS/FX3MxK
	 jqw2HVPDnRGGw==
Message-ID: <sashiko-outbox-272196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 04/16] unwind_user: Support register rule for SP,
 FP and RA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261216053228.145757-5-irogers@google.com>
References: <20261216053228.145757-1-irogers@google.com>
 <20261216053228.145757-5-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:42:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] unwind_user: unwind_user_next_common() rejects unchanged SP
  when !ra_valid
--

commit 1148ae14b805f0b478b1407dded423656700729f
Author: Jens Remus <jremus@linux.ibm.com>

unwind_user: Support register rule for SP, FP and RA

This commit adds architectural register-state extensions and
UNWIND_USER_REG_REGISTER handling to unwind_user so DWARF CFI register rules
for SP, FP, and RA can be resolved in topmost and signal-interrupted frames.

> diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
> index 16ba2246c38b8..37d806d38001c 100644
> --- a/kernel/unwind/user.c
> +++ b/kernel/unwind/user.c
> @@ -183,6 +183,11 @@ static int unwind_user_next_common(struct unwind_use=
r_state *state,
>  		if (!add_user_off(cfa, frame->sp_off, state->ws, &sp))
>  			return -EINVAL;
>  		break;
> +	case UNWIND_USER_REG_REGISTER:
> +		if (!state->regs_valid ||
> +		    unwind_user_get_reg(state, &sp, frame->sp_reg))
> +			return -EINVAL;
> +		break;
>  	default:
>  		if (unwind_user_read_reg(state, frame->sp_rule, cfa,
>  					 frame->sp_off, &sp))
> @@ -211,6 +216,11 @@ static int unwind_user_next_common(struct unwind_use=
r_state *state,
>  			return -EINVAL;
>  		ra =3D state->ra;
>  		break;
> +	case UNWIND_USER_REG_REGISTER:
> +		if (!state->regs_valid ||
> +		    unwind_user_get_reg(state, &ra, frame->ra_reg))
> +			return -EINVAL;
> +		break;
>  	case UNWIND_USER_REG_UNDEFINED:
>  		state->done =3D true;
>  		return -ENOENT;

[Severity: Medium]
Should the SP monotonicity check in unwind_user_next_common() also allow
sp =3D=3D state->sp when state->regs_valid is set?

Between the SP and RA switches, unwind_user_next_common() checks only
state->ra_valid:

kernel/unwind/user.c:unwind_user_next_common() {
	...
	if (!signal && (state->ra_valid ? sp < state->sp : sp <=3D state->sp))
		return -EINVAL;
	...
}

On a non-link-register architecture such as x86, unwind_user_init_regs()
sets state->regs_valid while leaving state->ra_valid false.  A topmost frame
with an unchanged SP (for example, DW_CFA_same_value on SP) then fails with
-EINVAL, falling back to FP unwinding or truncating the user stack trace.

Since unwind_user_next_common() clears state->regs_valid alongside
state->ra_valid after one step, allowing sp =3D=3D state->sp when
state->regs_valid is set preserves termination while supporting these
register-rule frames.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053228.1457=
57-1-irogers@google.com?part=3D4
