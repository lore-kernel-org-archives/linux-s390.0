Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487097;
	b=IX8VLkXGFW5OOnlQCt7gzWw9BdCYrNc1OqoYnwznsM2SmB3kY9WcKV76OEswfoGZOX/B
	 kUsIyYzjsJqUTPEsi6ThqZXGTw3b1OdsYcUmKq1jDTVGjC6dNwFC+vFfumqmXT9FYtfZl
	 +Pj6BEgZX1dkvTuSgCj1Ow1w3bX4bRKVpOhkmdHQU+fJ059u1OrPLAgFuGKveKZ4ptx/d
	 m1QXiPH7Dr0UnuD4Ctid9UrNNaksIV865EJobR4E1rtneCvffOE+MfglqCEgW7JmTZnoL
	 +3KnoJiKIL2Ndc3eBP+mkpjNGvSmnkqFd17zaifAyh3TT/5gtUKh/mt1+TdTTeGJSUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GVDaoK6ABRJSeI+qq0mH+u5eFqxUV4U9NC8hVA8Df4g=;
	b=1Ni/dgsnqc6ELqcySx9xXNAODgGhxiSMV1QP0+3a88yNy8H6BukVpgEJ4xW3osp06anP
	 zKbrQcGMGGjrKOJMkbNlS4ZqngSIAyOLqJk9ZFt2aQL3evXlbj2cRScZoCu63m+aKDe0o
	 2q7nAy0N9965FBT0EIm1RE7+TNmBL+WQmCBWPe7o/n2ylDaNxvVTWB6xgVN+J544NfmHw
	 UzMaijH15WCQuTQlladKe4t1Urn6ky+kdTszWmuLzpDRpr5PcAouZjvEEbAICBQ09KG/0
	 NoItIaJzUHaDsx4hh4TruIty5arLD5vHxqkWm2WeHtCtOSb57X311pLyIEEUdg5MWjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljW4H8us;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7912606A31D;
	Thu, 17 Dec 2026 05:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljW4H8us
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9FB1F00936;
	Thu, 17 Dec 2026 05:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797487097;
	bh=GVDaoK6ABRJSeI+qq0mH+u5eFqxUV4U9NC8hVA8Df4g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ljW4H8uskqXgAtEE6tPkEmaPisaFvtyP8S2yULk/UcmYWUVhynxv82MaZUeuIDpph
	 E3HiR2eOA6P/cR8cnNccGSE0ZdcJ/eilQKSoIcrI1y8GGiv+APIQHV3uqEHfoJw6+d
	 PF7aXTHivPL4SAxhTlWrQUlQvt8iSYDcrUtsNRt9e1tQgmoibmjm1IqXZO7Ya2it9T
	 UBJkwuJBciGbvF6hYonaI2/gwny8HvC3YuKJd2uZVwLEKWf0NqySOzPzMHze7J30Eg
	 648LXa/BcLHd6ozjxVW/CdSl2mxtpifgLbgDbDUsQq+s91/P1oNfQfTpFqQaxTQO3W
	 GKzNyIZzhFlag==
Message-ID: <sashiko-outbox-274573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v6 04/15] unwind_user: Support register rule for SP,
 FP and RA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261217054630.1711222-5-irogers@google.com>
References: <20261217054630.1711222-1-irogers@google.com>
 <20261217054630.1711222-5-irogers@google.com>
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
Date: Thu, 17 Dec 2026 05:58:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] unwind_user: unwind_user_next_common() rejects unchanged SP
  when !ra_valid
--

commit 27479fa26f05b7f71ce16671821627fc16e36dba
Author: Jens Remus <jremus@linux.ibm.com>

unwind_user: Support register rule for SP, FP and RA

This commit adds architecture hooks and generic support in
unwind_user_next_common() for resolving UNWIND_USER_REG_REGISTER rules on
SP, FP, and RA when state->regs_valid is set.

> diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
> index b77ba40589c46..096e7935291a3 100644
> --- a/kernel/unwind/user.c
> +++ b/kernel/unwind/user.c
> @@ -187,6 +187,11 @@ static int unwind_user_next_common(struct unwind_use=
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

[Severity: Medium]
Should the SP monotonicity check below also allow sp =3D=3D state->sp when
state->regs_valid is set?

kernel/unwind/user.c:unwind_user_next_common() {
    ...
	if (!signal && (state->ra_valid ? sp < state->sp : sp <=3D state->sp))
		return -EINVAL;
    ...
}

On a non-link-register architecture such as x86, unwind_user_init_regs()
leaves state->ra_valid false while setting state->regs_valid true.

If the topmost frame has an unchanged SP and recovers RA from a register
(for example, an epilogue that pops the return address into a scratch
register with CFA =3D SP + 0), this check rejects the step with -EINVAL and
falls back to FP unwinding or truncates the stack trace.

Because unwind_user_next_common() clears state->regs_valid alongside
state->ra_valid after one step, permitting sp =3D=3D state->sp when
state->regs_valid is set cannot cause an unwind loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217054630.1711=
222-1-irogers@google.com?part=3D4
