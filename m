Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552945;
	b=tW1UUCLxRVJRkPfbnM16X+d7of89JnE82+aG0VTpYstWPZi+gbDTHBEdpU4BP+zYbpFI
	 GodSIpTwocEsjjePTYqfOhSmgmxGR0K7I3NWN8IX7elW+ooBxWi7pL3pww72QBXMUM+U7
	 bwkQJ9pG8TVEQ6opoxkNRNRBRPr/Y10V6x7VZwpSnqWm2Cn91hAWJSrGriWz+pkeVwJWn
	 +hRUbqqUZDPUJueHnuL4nGjTDpUTQDgUElS57p1h23yWUJNImPKQNixNgP15I9VCoKxZb
	 kb4Min90g0kYElbMpPKs5zH6uujTjYzfc4x+ZiTrshUiT+2ow0LDLTWftOlSDwn496A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zdWS6DDXUL19V1HoGZHjYIjz5BmTcj11QahN7dOKZbc=;
	b=Zr1+g8yf6QLZjvmKw7T5oUV7naGjcd+RJuQppVDrcZVTynIEL/kBW1jc8IB0hQUftlfD
	 6hIr8mXgag9jNJl3MO5hm7JNEoK9XP7fjK4yiv1xmhO1Wdb0+VBUNHm3M9fW2L7R3cnaa
	 YPrxqsHZ7Gz7IV4J9FCa3bGYiOl96T0j43f38khgfXY18jA4ck9Pp56HrtB/QJQ68vpEv
	 uKsYEIj0q6Ctw5S3FlhCIpyP9ZB8TRpxCYM+0Ou0QeSIHh6V4nGYRSOsAujifwtqgeM91
	 F1ZBNB9q3Ww3GYLzhkFYZz3/wTncwAtjw+KQGUZrhSbw9PBqXNvl1sne+IBwJ3Tc80Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jr9L4u72;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CAE606A31F
	for <linux-s390@vger.kernel.org>; Tue, 29 Dec 2026 14:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jr9L4u72
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681e3bfaee2so5366235d50.0
        for <linux-s390@vger.kernel.org>; Tue, 29 Dec 2026 06:02:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798552944; cv=none;
        d=google.com; s=arc-20260327;
        b=gQqYmPqCBhoyUEgGilbvy0ewXOvjV6GqAhIg1WcvK9dcADAld18ImFcXBcQWg3oDr/
         dPpyVgNSjF97xPasUqqADg5M9a3XJgePaVw3pTM/cielg9G1hzE5zIkgV1QHrppmCWai
         Z2/v7zTF/4gqVReMoz5nEHPEXKpsiGbo0ijhCeyJEL41QxwwhX+1Ia6FdmqNHUDMhgky
         EIYgNprgdtGQmUF5AqJl6GFagh/GYJl3kFb0Crt4tnuqYGDXbQ8sJ79UyPYf/TRHs/KM
         CSmd0Mfbg3HElwJDv4KUqi0rpBio/kQDjItb+q5Vhqaf8ua95HO5yh89kzB86Jbphras
         v36A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zdWS6DDXUL19V1HoGZHjYIjz5BmTcj11QahN7dOKZbc=;
        fh=7qXBbBxDSgtiieHoWTimPAezXmZFDPJkYv3p/cavEs4=;
        b=ZVZhKcpkHChSmutM2fChg8SK6SeKbU7YYiWInJXfnE2v7CSeQGk0oCpngmCV1TZOKz
         lZzYVBmmK6xvQIBzyEsJ6Gr7VlvTNrC/dxU2G2zPMA0IICeH+V+hHNt8UgAWo/f0SWC9
         LTxXh9TXTXuwFLqOp7diImWk6cSaNo1oz8g3SSskMzeOtLc3AtY6zv2fwzWhKoMdS9u5
         BDE7xOn3fH2YF0Vvwvtaypa6UilN2RGJKrxvOfPx2czohvJshqtTYd59mU8gq3gAPRRb
         0bU+LdsDtu9ap/29o4v5R5otboRhDI+joS4WRAsk3b8eWh2mcs9UOhvKGDH0TspYv4Nb
         MLsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552944; x=1799157744; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zdWS6DDXUL19V1HoGZHjYIjz5BmTcj11QahN7dOKZbc=;
        b=jr9L4u72mGfwi8f4ZtsB8PZtfrBNlk3+Fz9xwTnJU1XUQBY+tJ3H40H0M93kPZsIYF
         xG33gT25lRUuImy7JPsBMKSqMLyl/lpsyQ9oF9N5OcX9ZkWi37CF8XlTthSk2VlfRtHT
         sowT8+MK67y0wR/kdMWQLTrX1QPAYU8qO/m+EeyjhnPq1NBUcVFk72mSm1bQw/bIcsws
         k3//wdi2Kl1J4ptTjSMeuzbAewebBNuN1DQ7a+qoEKQW5ZFIm2bnVaCjIUVK2BMVlhbx
         EJVD+zClCaQY0A3q4BOP3olySRuqxhNehXlujb7Zbkw7w4utbvLZeVKVqyPluNt3e1H9
         v4AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552944; x=1799157744;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdWS6DDXUL19V1HoGZHjYIjz5BmTcj11QahN7dOKZbc=;
        b=neetVFh4WkunRDG4WFqKNr28pJ3kCP8EFD6/MP2Sm/QJ9M1GkQED/U+fdGj5+ABIEi
         78spLicPxBW05toKNXY3e1PTn/xe6/GhW3yMIdO6YPIvUWgRfJPnu7qyVlxA9Evmtsfh
         Bj7PCl5daCzdUptJWJCU7xhdDFyuqNhklXxVtXUOR16/oMuWdqssRQ1D5W3WYamV1iT1
         DL8ZkrKYXzDtT4MCENxJsBJ0cmXGhJFesxGYZPBMotqPgwdwL/K2VUmXvMualGvkC+Op
         JS667Sz9OzxnUnKpYHoEZtGMcR7JRbNX3Pb2HKlnE38bZ5J1fn0M1ubHDtCJ2tjSFh81
         +RHg==
X-Forwarded-Encrypted: i=1; AL+hErEckVh+mv++kHk7PBwdJ2hEOsiBYBfu+rbu4OfdtN4ajN5VRlJX6KIt/UEgKIA9zHTEfzzZ3u7tZHkp@vger.kernel.org
X-Gm-Message-State: AB4q+uGO+lIMr+5Q6hxL+DJmTNYXyrZoxLn+vU/KQe1lAwmfLwmYXXwg
	GXaK3+YUzEAh5Wvi1q8hgU5OGJ+9TGMssDG6ae69l1nVPE/YFORO97oZzXb+w9XIffSIdFVF0CM
	KP8+F7o0U3RhWmojhgccvfZyAyuQLHLU=
X-Gm-Gg: AZFdTZclTijnsXfn0JVUet98GJCKWleIcjwb1Oo0Eg+U74gy9IOQpv0B6AhymhxIKkl
	CSTu7HEXjioaqoXW4a8qQDvde+dgr7w2Pr73OhTGa2oMA/sKP6kV/Q05UI3VPKxZ9czzcZVuyfL
	aN+k8AWLsvG5Hb8EkVth612B0xwfGJZVJizps8GdKMbBDxqHBmF3giK2LIXCKaeyTUjROhk/KvP
	gT+6rgEk885shs667ZMU7v/ovlgre9+5n5ty0V3DCn94nGz6vNJbRbEsExRbfn7vqS7Y0Qlbuns
	HM7N/AO1qJ30ziUjRVlOxWU8TGvUsE41kR4UZ6AU1+8eGqwZIe748uSVxi7YLJ9VgfTJI3yu1bV
	wrUR2PiKQ8r99Zh7I+S10pjdcrnUyU26DtH58PPnoEVktlT+WYnlWsJkL0S2DmxGBLxoUMRtXLq
	lyDYv81klUYeiBXN0=
X-Received: by 2002:a05:690e:4802:b0:682:20ae:b9a0 with SMTP id
 956f58d0204a3-68220aebdb5mr3068263d50.16.1798552944059; Tue, 29 Dec 2026
 06:02:24 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225075703.2659345-2-bestswngs@gmail.com> <179853157049.2435140.7373785155930851787@kernel.org>
In-Reply-To: <179853157049.2435140.7373785155930851787@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 29 Dec 2026 22:01:48 +0800
X-Gm-Features: Aa3M54rlYw9Gl2ht6ftAiYEGObz03MdmXRx-_dBOIK0obIBm0EMgILP3UR908rM
Message-ID: <CANgPUi3YW-xQxRaBRmQs0HhoM1PLVbdxbwUY-=jgcyDFkPPLpQ@mail.gmail.com>
Subject: Re: [PATCH net v3] net/smc: skip CDC receive action after connection teardown
To: netdev-bot+sashiko@kernel.org
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, 
	sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com, 
	guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 4:06=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 (3) =C2=B7 High: 2 (2) =C2=B7 Medium: 0 =C2=B7 Low: 0 (1)
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> New issues:
> - [High] The new `!smc->conn.freed` guard in smc_cdc_msg_recv()
>   (net/smc/smc_cdc.c:431) does not close the stale conn->rmb_desc=E2=80=
=A6
> - [High] conn->freed is a reusable boolean, so smc_cdc_msg_recv()
>   (net/smc/smc_cdc.c:431) cannot detect that the connection was freed=E2=
=80=A6
>
> Pre-existing issues:
> - [Critical] This problem wasn't introduced by this patch, but
>   smc_conn_create() publishes a connection in lgr->conns_all through=E2=
=80=A6
> - [Critical] This problem wasn't introduced by this patch, but
>   smc_cdc_msg_validate() assigns `conn->lnk =3D link`=E2=80=A6
> - [Critical] This problem wasn't introduced by this patch, but the
>   producer cursor count in a peer's CDC message is never checked against=
=E2=80=A6
> - [High] This problem wasn't introduced by this patch, but
>   smc_buf_unuse() (net/smc/smc_core.c:1246) releases conn->sndbuf_desc=E2=
=80=A6
> - [High] This problem wasn't introduced by this patch, but the
>   failover_validation path in smc_cdc_rx_handler() still runs without=E2=
=80=A6
> - [Low] This problem wasn't introduced by this patch, but the comment on
>   `freed` in struct smc_connection (net/smc/smc.h:282) says "normal=E2=80=
=A6
>
> --
>
> net/smc: skip CDC receive action after connection teardown
>
> This commit updates conn->freed under sk_lock.slock in smc_conn_free() an=
d
> smc_conn_create(), and makes smc_cdc_msg_recv() skip
> smc_cdc_msg_recv_action() when conn->freed is set. The goal is to stop th=
e
> CDC receive path from dereferencing conn->rmb_desc after smc_buf_unuse() =
has
> returned or freed the buffer.
>
> > diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> > index 32d6d03df3214..499a2473b79b4 100644
> > --- a/net/smc/smc_cdc.c
> > +++ b/net/smc/smc_cdc.c
> > @@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, =
struct smc_cdc_msg *cdc)
> >  {
> >       sock_hold(&smc->sk);
> >       bh_lock_sock(&smc->sk);
> > -     smc_cdc_msg_recv_action(smc, cdc);
> > +     if (!smc->conn.freed)
>
> [Severity: High]
> Can smc_cdc_msg_recv() still reach a stale conn->rmb_desc when the handsh=
ake
> retries on the same smc_sock?

This is a pre-existing handshake-retry issue (mainline already leaves
conn->rmb_desc set before smc_buf_create()), and is covered by Bryam
Vargas's series  ?  [1]


>
> smc_buf_unuse() in net/smc/smc_core.c releases or frees the RMB descripto=
r,
> but conn->rmb_desc is not cleared. smc_conn_create() then sets conn->free=
d
> back to 0 before a new RMB exists.
>
> On the server, the sequence would be:
>
> smc_find_rdma_v2_device_serv()
>   smc_listen_rdma_init()         /* conn->rmb_desc assigned */
>   smc_listen_rdma_reg()          /* fails, is_reg_err may be set */
>   smc_conn_abort()
>     smc_conn_free()
>       smc_buf_unuse()
>         smcr_buf_unuse()
>           smc_buf_free()         /* conn->rmb_desc now dangling */
>
> smc_find_rdma_v1_device_serv()
>   smc_listen_rdma_init()
>     smc_conn_create()            /* back in conns_all, freed =3D 0 */
>     smc_buf_create()             /* can sleep before rmb_desc is replaced=
 */
>
> If the retry reuses a link group with an active link, a CDC message that
> resolves to this connection before __smc_buf_create() assigns the new
> descriptor passes the freed check. smc_cdc_msg_recv_action() then does:
>
>         diff_prod =3D smc_curs_diff(conn->rmb_desc->len, &prod_old,
>                                   &conn->local_rx_ctrl.prod);
>
> Is that a use-after-free read of the old descriptor?
>
> Would it work to clear the descriptor pointers under slock when they are
> released and test conn->rmb_desc here, or to clear conn->freed only after=
 the
> new buffers are installed?
>
> [Severity: High]
> Is a boolean enough to detect that the connection was freed and then
> re-created after the lookup in smc_cdc_rx_handler()?
>

This is also pre-existing: conn->freed only resets to 0 when a failed
handshake retries smc_conn_create(). For established connections it
transitions 0 -> 1 once, closing the teardown UAF targeted here.

[1] https://lore.kernel.org/netdev/20261112-b4-disp-1c8d3a53-v6-0-36a38ae35=
021@proton.me/

Thanks,
Weiming Shi
