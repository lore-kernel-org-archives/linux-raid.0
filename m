Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799379;
	b=gkbUDhT95ncSmEbE8CJQx128UAUVoecoy/zmorEGiqVHBUq+plshVJd7D8huIuavdTZ2
	 CvxO1aGvrAohtqIOYKDJYpqk+/gUQ/E5gDYyAIDgj0mfH5CYG6xUVoKneHN6sNzyvKQhZ
	 gPI5/wfoPbH+mmlOSU5rf/TpOjkou4Z4UCCFSDg+nrT87edKMDfCHh3iJSE+eREuX1vym
	 2WKRLnWxfOCr4D4iH3PedodTdPhh9/bDXx6VnCBio34gmukb8BzIAvLlgunj5GjA8fnL+
	 C1lX80JgcmBSUK5QCKwa8bxP6hSf+A2JVdTRUXQ3vGbGQmE+4WHP0AFWa7OagfbOwqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799379;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=VHeRiXMtV1sozmZMkgs1TynDNebiGYpmykreGCesgvQ=;
	b=JUKo+ZjScUEANyUfMRnY+pi0J0PAFyu28IQ/EMbt8WJqjDxbNi47XNOGOWSB6WGyfBW/
	 ou4XRHb27J7cWKGBXKt4dEXG8AdAgyDpjgAsz+2pCbhTeIMvLL4ChNKDT4aAWwz6nhTnF
	 447LXDYbwXKq6q1XFLjKa++GQ/iEaFff2f4IpwtXi5QctP9A5vXhGFYJHvwF0+9qCnPE1
	 8cAaXLo0WMVpK4bUp/mMziCdO3ppWgRf1q9URqk1cPBo8rbZ/poL0DVFmHomc39k3URAz
	 hXpYkM6WQxcpmN3P4w/EgkTFHXU03r4ZvpPjqhYs2oxd9En46RCsnjPJ72BxHdUcJZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=jfexkTay;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8298606A31F;
	Fri,  1 Jan 2027 10:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8298606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=jfexkTay
Received: from [192.168.1.112] (dynamic-089-012-095-099.89.12.pool.telefonica.de [89.12.95.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 691474C442F803;
	Fri, 01 Jan 2027 11:29:06 +0100 (CET)
Message-ID: <273ecaef-3ba5-4757-95aa-6779b8d91ef2@molgen.mpg.de>
Date: Fri, 1 Jan 2027 11:29:04 +0100
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] md: check for a reshape before a resync
To: Miroslav Cimerman <mc@raidlab.org>
Cc: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>,
 Li Nan <magiclinan@didiglobal.com>, Ni Xiao <nixiao@fygo.io>,
 linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261228041134.2734962-1-mc@raidlab.org>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261228041134.2734962-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798799346; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=VHeRiXMtV1sozmZMkgs1TynDNebiGYpmykreGCesgvQ=; 
	b=jfexkTayBBpTTAy8b4+AnVBICmyB1iLliXcO4Vx0LLne3Oh5YAiNXOwO1R4jbFotxAQJmxzBrC5t
	Lxus/aj9mG+1R8Zzq/r51qS7o5GtjJcQ+bmaSCY4Q8f5oyTzSyF/dzWHY0mMZSC0+IpJtULPUO6oic
	45Y2qYx/u/BXreCHGYhaPC9TDnnP6zIndHesPSvu/RwAjYmgi/SNxs8mz3etWk3aecgavVgn27QaAP
	MnyUe1fjIfyBGN1C1g8waGRvw7pramq96tOdxhVzmB0BVCFhg31r8SaXi51qV8NglLwtRTIYoCN9Ln
	GXbAg8dG7JKYQAPJW9Ab+3KbJkr80A5Q==

AI disclaimer: Assisted by claude-opus-5.6

Dear Miroslav,


Thank you for the patch. I hit the same BUG_ON() when shrinking a RAID10 
from six to four devices, and killing the VM during the reshape:

     md: resync of RAID array md0
     md: md0: resync done.
     md: reshape of RAID array md0
     kernel BUG at drivers/md/raid10.c:4705!

On v7.4-22496-gf69035c81d74 this happened in 10 of 10 runs (without a 
bitmap and with the classic one), and with your patch in 0 of 10.
  
  

Two more observations you might want to add to the commit message: 
  

  
  

1.  After the BUG_ON(), the array cannot be assembled any more, also not 
with your patch. The superblocks have the new data offset already, but 
the reshape is still marked as active: 
  

  
  

         md/raid10: offset difference not enough to continue reshape 
  

  
  

     The data is complete in the new layout, and could be read again 
after `mdadm --create --assume-clean` with the new geometry and data 
offset.
  
  

2.  The missing resync can be seen when growing a RAID10 without a 
bitmap, too. I changed one mirror copy in the part that was already 
reshaped before assembling the array. Without your patch the copies 
still differed at the end (3 of 3 runs), with it they did not (0 of 3). 
  

  
  

Regarding the Fixes: tag, v6.18.65 and v6.19 have b7ee30f0efd1 (“md: fix 
sync_action incorrect display during resync”), and are not affected in 
my tests, but v7.0 and v7.3.6 are. So your two tags look right to me.

Tested-by: Paul Menzel <pmenzel@molgen.mpg.de>


Kind regards,

Paul


PS: This is a shortened version of the test, without the data checks. It 
hits the BUG_ON() in 5 of 5 runs without your patch, and in 0 of 5 with 
it, where the array ends up clean with four devices. I used QEMU 11.2.0, 
mdadm 4.6, and a kernel configured with

     make x86_64_defconfig kvm_guest.config
     scripts/config -e MD -e BLK_DEV_MD -e MD_RAID10 \
         -e NET_9P -e NET_9P_VIRTIO -e 9P_FS
     make olddefconfig

The VM uses the root file system of the host read-only. Run `run.sh 
/path/to/bzImage` in an empty directory with about 25 GB of free space, 
and with an executable `init.sh` in it. The directory must not be below 
/dev, /proc, /run or /sys, as the VM mounts its own ones there.

run.sh:

     #!/bin/bash
     # run.sh BZIMAGE
     for i in 1 2 3 4 5 6; do truncate -s 4G d$i; done
     for p in 1 2; do
         qemu-system-x86_64 -enable-kvm -cpu host -smp 8 -m 4G \
                 -display none -serial stdio -no-reboot -nic none \
                 -kernel "$1" \
                 $(printf -- '-drive file=d%d,format=raw,if=virtio ' 1 2 
3 4 5 6) \
                 -virtfs 
local,path=/,mount_tag=root,security_model=none,readonly=on,multidevs=remap 
\
                 -append "console=ttyS0 quiet root=root rootfstype=9p 
rootflags=trans=virtio,version=9p2000.L ro init=$PWD/init.sh oops=panic 
panic=-1 P=$p" \
                 </dev/null
     done

init.sh:

     #!/bin/bash
     # init.sh: PID 1 of the VM, P=1 (reshape and crash) or P=2 (assemble)
     export PATH=/usr/sbin:/usr/bin:/sbin:/bin
     mount -t proc proc /proc; mount -t sysfs sysfs /sys
     mount -t devtmpfs dev /dev 2>/dev/null; mount -t tmpfs run /run
     if [ "$P" = 1 ]; then
         mdadm -C /dev/md0 --run --assume-clean -l10 -pn2 -c512 -n6 \
                 -z3584M --data-offset=128M --bitmap=none /dev/vd[a-f]
         mdadm --grow /dev/md0 --array-size=7340032      # four devices
         while :; do
                 dd if=/dev/zero of=/dev/md0 bs=64k count=1 oflag=direct \
                         seek=$((RANDOM * 3))
         done 2>/dev/null &
         sleep 1
         mdadm --grow /dev/md0 -n4
         sleep 2
         cat /proc/mdstat
         echo b > /proc/sysrq-trigger
     else
         mdadm -A /dev/md0 /dev/vd[a-f]
         mdadm --wait /dev/md0
         sleep 5
         mdadm -D /dev/md0
         echo o > /proc/sysrq-trigger
     fi
     sleep 60
