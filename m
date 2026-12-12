Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100175;
	b=Rl3D97VqopE1TMy76ladHbtVxvndGUnTvHoG+7cQLLt5YQcE9ona4HgILGF0g9ZHQl9h
	 dQccdzFVGmvJhO88lNwS4ZlWPY9p33BvFEF5HIgSFJ8OEhyviwCw6jpnllLQe05ICaeFU
	 h0yzm7tRvpbEy3aHGchYNDaM5qs7eMIhhTdqa5YjWR78VaHIdGf2uh8z/OoAklWrMzB0K
	 BUoiUWQrkvkEkHcFsYobcRbJg7BTUpOZ+v5UjKyyv5qXefmDm4Mb4hwzxgMAkUrPj83iY
	 G4If1x0OLjGZihTMtfau4XHkeFCnP551zAgR20JBMHkLhbuKrvRFqyhpBV4Dfu+YePA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100175;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=9m+je+lvEdXTMi8z1+V+QeJ/JUFsTUtr21EcXQ3UY/M=;
	b=Rf4mbAVMj9vHPAk+1sWNjnTVu4hEQVqDcxIxpHaQyfQ/dhCBZhetiSZU4lYYfr1sFFyy
	 0xRSbkqYApY2IzprXrz8VzrWeNBjFeTfjj2jGb81DYvJCZnFEyGgoevNLHiifjyCpdM9R
	 g0BNmAIJbYernGFcQYdkxy3KNjn0mZA+cQNq/vp4Z5ibA+wC0obAD5NOTcXaWUvDJQncG
	 xvAIm+IU/PUBDj8ZvxLHJb2kHuc8iLfXrdak9Njx5Kg8z1S39BVoQkILDlCoxwHCeG59d
	 mExcBz+t0EzINN4OkBx/wAs1O4FNg9j+9AmVz3DRHG+GTGbol9tNi5nfVLM7ZaG3YYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=g4WBgn4N;
	arc=none smtp.remote-ip=185.70.43.98
Received: from mail-4398.protonmail.ch (mail-4398.protonmail.ch [185.70.43.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FA4606A33A;
	Sat, 12 Dec 2026 18:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3FA4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=g4WBgn4N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797100172; x=1797359372;
	bh=9m+je+lvEdXTMi8z1+V+QeJ/JUFsTUtr21EcXQ3UY/M=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=g4WBgn4NDyUBkgidrrFacYq+C/oAY78JRm+YHHACnY1YoGZ7Y1gvpaU6hRhDqlkOW
	 w2otLtFJTN5leuOVQgXg72KnCQ7Kr/G6GKq+P2TmZPvyIk80Z3OfJURgyrlZZYZ1IO
	 S1HEj6HPSppWzCWuQ2OxHmXPTP1MkfeL7Tupi04Iorr5skE9IlZFE4K/OwUoZ/HI9a
	 oDfSx7iLlwQCIh4w4km+GFxYio9EHG3/gkjiHG5tpk2Llcn+A6t8wG5f+Dccub4cJZ
	 SDWppM/OOMTMxjaEBiGIlF0ksvyXB3VBDwWcUY5WNOe77VZm261Btz6IBa5AthTWkD
	 HkvXmmQtDf56g==
Date: Sat, 12 Dec 2026 18:29:27 +0000
To: netdev-bot+sinfo@kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>, Mahanta Jambigi <mjambigi@linux.ibm.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>, Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, furina.see.fun@gmail.com
Subject: Re: [PATCH net] net/smc: reject CLC ACCEPT with version greater than SMC_V2
Message-ID: <shtvWeOElt60y0zmCte2LeRot6amisHnBx6uW_0XkZee5MDo0zkJdSx4FPD9u43-a2ffDI2dmsVudMBcoZWW30roHByhW9RxL0z085tk5Wk=@a7snv.com>
In-Reply-To: <179709950272.3307.1518948944190340555@kernel.org>
References: <20261212181528.2778191-1-arsenova@a7snv.com> <179709950272.3307.1518948944190340555@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: aeb3ccd242c731de5ffe881f83ef16877609f304
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Sunday, December 13th, 2026 at 2:18 AM, netdev-bot+sinfo@kernel.org <net=
dev-bot+sinfo@kernel.org> wrote:

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
>

Thanks for the pointer. The missing information:

Discovery: found by an AI code review agent while reviewing the SMC CLC
handshake code. It flagged that smc_connect_check_aclc() accepts any ACCEPT
with hdr.version >=3D SMC_V2, while smc_connect_ism() only runs the V2 setu=
p
block when hdr.version =3D=3D SMC_V2. That leaves ini->ism_selected at its
default value 0, so on clients with only V2 ISM devices ini->ism_dev[0] is
NULL when smc_conn_create() takes the lgr lock.

Validation: reproduced without modifying the kernel, in a QEMU (virtme-ng)
guest with CONFIG_SMC=3Dy, CONFIG_DIBS_LO=3Dy and CONFIG_TUN=3Dy. A userspa=
ce TUN
peer answers the AF_SMC client's 192-byte CLC PROPOSAL with a 78-byte SMC-D
ACCEPT carrying hdr.version =3D 3, typev1 =3D SMC_TYPE_D, typev2 =3D 0 and
d1.chid =3D 0. The unpatched kernel panics in _raw_spin_lock_bh(), reached =
from
smc_conn_create() -> smc_lgr_create(), dereferencing NULL at 0x60
(the lgr_lock offset in that build).

Testing: same reproducer on the patched kernel. The client sends a 44-byte =
V2
CLC DECLINE (peer_diagnosis 0x030c0000, SMC_CLC_DECL_VERSMISMAT), falls bac=
k
to TCP and transfers data with no Oops or warnings. A W=3D1 build of net/sm=
c/
is warning-free. checkpatch.pl --strict reports only one pre-existing gap i=
n
its own signature tag list: it does not know "Assisted-by:" yet, so it emit=
s
"Non-standard signature" plus an address-format complaint for the
"Assisted-by: DeepSeek:deepseek-v4.1-flash-1017" tag this patch carries.
There are no SMC selftests under tools/testing/selftests/net/, so none were
run.

I will fold this into the commit message the next time a repost is needed
for other reasons.

Thanks,
Yun Wang
